// Author::ImaadUllahKhanYameen
// The whole exchange between the two apps, using in-memory databases.
import 'package:cryptography/cryptography.dart';
import 'package:drift/native.dart';
import 'package:dumper_ticket/core/checks/trip_checks.dart';
import 'package:dumper_ticket/engineer/data/engineer_db.dart';
import 'package:dumper_ticket/engineer/ticket_service.dart';
import 'package:dumper_ticket/operator/data/operator_db.dart';
import 'package:dumper_ticket/operator/operator_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('register, join, trip, ticket, receipt, replay', () async {
    final eng = TicketService(EngineerDb(NativeDatabase.memory()));
    final op = OperatorService(OperatorDb(NativeDatabase.memory()));
    final engKey = await Ed25519().newKeyPair();
    final opKey = await Ed25519().newKeyPair();

    await eng.setupSite(code: 'STE', name: 'Site A', pin: '1234');
    await op.saveProfile(
        opId: 'OP-014', name: 'Gul Khan', plate: 'LES-4521', pin: '1234', publicKey: (await opKey.extractPublicKey()).bytes);

    final reg = await eng.readRegistration(await op.registrationQr((await op.db.profile())!, opKey));
    await eng.saveOperator(reg!);
    expect(await op.joinSite(await eng.siteQr((await eng.site())!, engKey)), isTrue);

    final t0 = DateTime.utc(2026, 12, 4, 7);
    final trip = await op.makeTrip((await op.db.profile())!, opKey, now: t0);
    final first = await eng.record(trip.qr, now: t0.add(const Duration(seconds: 30)));
    expect(first.ticket!.ticketNo, 'STE-01');

    final receipt = await eng.receiptQr(first.ticket!, engKey);
    expect((await op.acceptReceipt(receipt, now: t0.add(const Duration(seconds: 40))))!.ticketNo, 'STE-01');
    expect(await op.acceptReceipt(receipt), isNull, reason: 'a receipt is used once');

    expect((await eng.record(trip.qr, now: t0.add(const Duration(minutes: 1)))).failure, ScanFailure.reused);

    final second = await op.makeTrip((await op.db.profile())!, opKey, now: t0.add(const Duration(hours: 1)));
    expect((await eng.record(second.qr, now: t0.add(const Duration(hours: 1)))).ticket!.ticketNo, 'STE-02');
    expect(await eng.checkChain(), -1, reason: 'times must survive the database round trip');

    await eng.db.close();
    await op.db.close();
  });
}
