// Author::ImaadUllahKhanYameen
// Engineer actions: site setup, register operators, record a scan, receipts.
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';

import '../core/checks/trip_checks.dart';
import '../core/crypto/pin.dart';
import '../core/qr/payloads.dart';
import '../core/qr/signed_qr.dart';
import '../core/tickets/tickets.dart';
import '../core/time/pk_time.dart';
import 'data/engineer_db.dart';

class ScanOutcome {
  const ScanOutcome.saved(Ticket this.ticket) : failure = null;
  const ScanOutcome.refused(ScanFailure this.failure) : ticket = null;
  final Ticket? ticket;
  final ScanFailure? failure;
}

class TicketService {
  TicketService(this.db);
  final EngineerDb db;

  Future<SiteData?> site() => db.select(db.site).getSingleOrNull();

  Future<String?> setting(String key) async =>
      (await (db.select(db.settings)..where((s) => s.key.equals(key))).getSingleOrNull())?.value;

  Future<void> put(String key, String value) =>
      db.into(db.settings).insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Future<void> setupSite({required String code, required String name, required String pin}) async {
    await put('pin', (await hashPin(pin)).encode());
    await db.into(db.site).insertOnConflictUpdate(SiteCompanion.insert(id: const Value(1), code: code, name: name));
  }

  /// Reads a registration QR. Returns null unless it is signed by the key inside it.
  Future<RegQr?> readRegistration(String raw) async {
    final s = SignedText.tryParse(raw);
    final r = s == null ? null : RegQr.fromFields(s.fields);
    return s != null && r != null && await s.verify(r.publicKey) ? r : null;
  }

  Future<void> saveOperator(RegQr r) => db.into(db.operators).insertOnConflictUpdate(OperatorsCompanion.insert(
        opId: r.opId,
        name: r.name,
        plate: r.plate,
        publicKey: Uint8List.fromList(r.publicKey),
        active: const Value(true),
        registeredAt: DateTime.now(),
      ));

  Future<void> setActive(String opId, bool active) =>
      (db.update(db.operators)..where((o) => o.opId.equals(opId))).write(OperatorsCompanion(active: Value(active)));

  Future<String> siteQr(SiteData s, SimpleKeyPair key) async =>
      signFields(SiteQr(siteCode: s.code, siteName: s.name, publicKey: (await key.extractPublicKey()).bytes).toFields(), key);

  /// Runs the checks and, in one transaction, saves a numbered ticket or logs the refusal.
  Future<ScanOutcome> record(String raw, {DateTime? now}) => db.transaction(() async {
        final scanAt = (now ?? DateTime.now()).toUtc();
        final s = (await site())!;
        final result = await checkTripQr(
          raw: raw,
          scanAt: scanAt,
          rules: SiteRules(siteCode: s.code),
          findOperator: (id) async {
            final o = await db.findOperator(id);
            return o == null ? null : KnownOperator(opId: o.opId, plate: o.plate, publicKey: o.publicKey, active: o.active);
          },
          nonceSeen: db.nonceSeen,
        );
        if (result is ScanRejected) {
          await db.into(db.failedScans).insert(FailedScansCompanion.insert(
              at: scanAt, reason: result.reason.name, opId: Value(result.opId), plate: Value(result.plate)));
          return ScanOutcome.refused(result.reason);
        }
        final ok = result as ScanAccepted;
        final day = pkDayKey(scanAt);
        final n = s.counterDay == day ? s.counter + 1 : (await ticketsFor(day)).length + 1;
        final no = formatTicketNo(s.code, n);
        final prev = (await db.lastTicket())?.hash ?? genesisHash;
        final saved = await db.into(db.tickets).insertReturning(TicketsCompanion.insert(
              dayKey: day,
              ticketNo: no,
              opId: ok.trip.opId,
              plate: ok.trip.plate,
              qrAt: ok.trip.generatedAt,
              scanAt: scanAt,
              nonce: ok.trip.nonce,
              rawQr: ok.rawQr,
              prevHash: prev,
              hash: ticketHash(prevHash: prev, dayKey: day, ticketNo: no, scanAtIso: formatPkIso(scanAt), rawQr: ok.rawQr),
            ));
        await db.update(db.site).write(SiteCompanion(counterDay: Value(day), counter: Value(n)));
        return ScanOutcome.saved(saved);
      });

  Future<String> receiptQr(Ticket t, SimpleKeyPair key) async => signFields(
      ReceiptQr(siteCode: (await site())!.code, ticketNo: t.ticketNo, opId: t.opId, plate: t.plate, exitAt: t.scanAt, nonce: t.nonce)
          .toFields(),
      key);

  /// Tickets whose day starts with [prefix]: 2026-12-04 (day), 2026-12 (month), 2026 (year).
  Future<List<Ticket>> ticketsFor(String prefix) =>
      (db.select(db.tickets)..where((t) => t.dayKey.like('$prefix%'))..orderBy([(t) => OrderingTerm.asc(t.id)])).get();

  /// -1 when no saved ticket has been edited or removed.
  Future<int> checkChain() async => verifyChain([
        for (final t in await ticketsFor(''))
          ChainedTicket(
              dayKey: t.dayKey,
              ticketNo: t.ticketNo,
              scanAtIso: formatPkIso(t.scanAt),
              rawQr: t.rawQr,
              prevHash: t.prevHash,
              hash: t.hash)
      ]);
}

String failureText(ScanFailure f) => switch (f) {
      ScanFailure.unreadable => 'Not a Dumper Ticket trip QR',
      ScanFailure.otherSite => 'This QR was made for another site',
      ScanFailure.notRegistered => 'Operator is not registered',
      ScanFailure.badSignature => 'Signature is wrong: QR edited or fake',
      ScanFailure.inactive => 'Operator is set inactive',
      ScanFailure.plateMismatch => 'Plate does not match this operator',
      ScanFailure.tooOld => "QR is too old. Check the operator phone's time",
      ScanFailure.clockAhead => "Check the operator phone's time",
      ScanFailure.reused => 'This QR was already used',
      _ => 'GPS check failed',
    };
