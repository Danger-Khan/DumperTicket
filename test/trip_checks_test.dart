// Author::ImaadUllahKhanYameen
// Unit tests for the QR protocol and the scan checks (spec: "Test plan").
// Run: flutter test
import 'package:cryptography/cryptography.dart';
import 'package:dumper_ticket/core/checks/trip_checks.dart';
import 'package:dumper_ticket/core/geo/geo.dart';
import 'package:dumper_ticket/core/qr/payloads.dart';
import 'package:dumper_ticket/core/qr/signed_qr.dart';
import 'package:dumper_ticket/core/tickets/tickets.dart';
import 'package:dumper_ticket/core/time/pk_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SimpleKeyPair opKey;
  late List<int> opPub;
  final t0 = DateTime.utc(2026, 12, 2, 7, 30, 16); // 12:30:16 Pakistan time
  const rules = SiteRules(siteCode: 'STE');

  setUpAll(() async {
    opKey = await Ed25519().newKeyPairFromSeed(List.filled(32, 7));
    opPub = (await opKey.extractPublicKey()).bytes;
  });

  Future<String> trip({DateTime? at, String sc = 'STE', String pl = 'LES-4521', String n = 'a8f3c2d91b4e7f60', GeoFix? gps}) =>
      signFields(TripQr(siteCode: sc, opId: 'OP-014', plate: pl, generatedAt: at ?? t0, nonce: n, gps: gps).toFields(), opKey);

  Future<ScanResult> scan(String raw, {DateTime? at, bool active = true, Set<String> seen = const {}, SiteRules r = rules, GeoFix? eng}) =>
      checkTripQr(
        raw: raw,
        scanAt: at ?? t0.add(const Duration(seconds: 46)),
        rules: r,
        engineerGps: eng,
        findOperator: (id) async =>
            id == 'OP-014' ? KnownOperator(opId: id, plate: 'LES-4521', publicKey: opPub, active: active) : null,
        nonceSeen: (op, n) async => seen.contains('$op/$n'),
      );

  ScanFailure? reasonOf(ScanResult r) => r is ScanRejected ? r.reason : null;

  test('time format uses +05:00', () {
    expect(formatPkIso(t0), '2026-12-02T12:30:16+05:00');
    expect(parsePkIso('2026-12-02T12:30:16+05:00'), t0);
  });

  test('normal trip is accepted', () async {
    final r = await scan(await trip());
    expect(r, isA<ScanAccepted>());
  });

  test('signature survives a round trip; any edit breaks it', () async {
    final raw = await trip();
    expect(reasonOf(await scan(raw.replaceFirst('LES-4521', 'LES-4522'))), ScanFailure.badSignature);
    expect(reasonOf(await scan(raw.replaceFirst('"sig":"', '"sig":"A').replaceFirst('=="}', '="}'))), ScanFailure.unreadable);
  });

  test('check 2: unregistered, inactive, plate mismatch', () async {
    final other = await signFields(
        TripQr(siteCode: 'STE', opId: 'OP-999', plate: 'LES-4521', generatedAt: t0, nonce: 'a8f3c2d91b4e7f60').toFields(), opKey);
    expect(reasonOf(await scan(other)), ScanFailure.notRegistered);
    expect(reasonOf(await scan(await trip(), active: false)), ScanFailure.inactive);
    expect(reasonOf(await scan(await trip(pl: 'XYZ-1'))), ScanFailure.plateMismatch);
  });

  test('check 3: older than 5 minutes is rejected (also a slow operator clock)', () async {
    expect(reasonOf(await scan(await trip(), at: t0.add(const Duration(minutes: 5, seconds: 1)))), ScanFailure.tooOld);
    expect(await scan(await trip(), at: t0.add(const Duration(minutes: 5))), isA<ScanAccepted>());
  });

  test('check 4: the same QR twice', () async {
    expect(reasonOf(await scan(await trip(), seen: {'OP-014/a8f3c2d91b4e7f60'})), ScanFailure.reused);
  });

  test('check 5: operator clock more than 2 minutes fast', () async {
    expect(reasonOf(await scan(await trip(at: t0.add(const Duration(minutes: 3))), at: t0)), ScanFailure.clockAhead);
    expect(await scan(await trip(at: t0.add(const Duration(minutes: 2))), at: t0), isA<ScanAccepted>());
  });

  test('QR made for another site is rejected', () async {
    expect(reasonOf(await scan(await trip(sc: 'ABC'))), ScanFailure.otherSite);
  });

  test('junk text is unreadable', () async {
    expect(reasonOf(await scan('hello')), ScanFailure.unreadable);
    expect(reasonOf(await scan('{"v":1,"t":"trip"}')), ScanFailure.unreadable);
  });

  group('GPS Enforce (checks 6 and 7)', () {
    const site = SiteRules(siteCode: 'STE', gpsMode: GpsMode.enforce, siteLat: 34.04120, siteLng: 71.46300);
    const near = GeoFix(lat: 34.04131, lng: 71.46288, accuracyM: 8, mocked: false);

    test('both phones at the exit: accepted with distance', () async {
      final r = await scan(await trip(gps: near), r: site, eng: near);
      expect(r, isA<ScanAccepted>());
      expect((r as ScanAccepted).distanceM, 0);
    });

    test('no GPS in the QR', () async {
      expect(reasonOf(await scan(await trip(), r: site, eng: near)), ScanFailure.gpsMissing);
    });

    test('fake GPS on either phone', () async {
      const fake = GeoFix(lat: 34.04131, lng: 71.46288, accuracyM: 8, mocked: true);
      expect(reasonOf(await scan(await trip(gps: fake), r: site, eng: near)), ScanFailure.gpsMocked);
      expect(reasonOf(await scan(await trip(gps: near), r: site, eng: fake)), ScanFailure.gpsMocked);
    });

    test('operator 300 m from the exit', () async {
      const far = GeoFix(lat: 34.04390, lng: 71.46300, accuracyM: 8, mocked: false);
      expect(reasonOf(await scan(await trip(gps: far), r: site, eng: near)), ScanFailure.operatorOffSite);
    });

    test('weak fix', () async {
      const weak = GeoFix(lat: 34.04131, lng: 71.46288, accuracyM: 80, mocked: false);
      expect(reasonOf(await scan(await trip(gps: weak), r: site, eng: near)), ScanFailure.gpsWeak);
    });
  });

  test('ticket numbers', () {
    expect(formatTicketNo('STE', 7), 'STE-07');
    expect(formatTicketNo('STE', 100), 'STE-100');
  });

  test('hash chain catches an edited ticket', () {
    var prev = genesisHash;
    final list = <ChainedTicket>[];
    for (var i = 1; i <= 3; i++) {
      final no = formatTicketNo('STE', i);
      final h = ticketHash(prevHash: prev, dayKey: '2026-12-02', ticketNo: no, scanAtIso: 'x$i', rawQr: 'qr$i');
      list.add(ChainedTicket(dayKey: '2026-12-02', ticketNo: no, scanAtIso: 'x$i', rawQr: 'qr$i', prevHash: prev, hash: h));
      prev = h;
    }
    expect(verifyChain(list), -1);
    final t = list[1];
    list[1] = ChainedTicket(dayKey: t.dayKey, ticketNo: t.ticketNo, scanAtIso: t.scanAtIso, rawQr: 'edited', prevHash: t.prevHash, hash: t.hash);
    expect(verifyChain(list), 1);
  });

  test('receipt round trip', () async {
    final eng = await Ed25519().newKeyPairFromSeed(List.filled(32, 9));
    final raw = await signFields(
      ReceiptQr(siteCode: 'STE', ticketNo: 'STE-07', opId: 'OP-014', plate: 'LES-4521', exitAt: t0, nonce: 'a8f3c2d91b4e7f60').toFields(),
      eng,
    );
    final s = SignedText.tryParse(raw)!;
    expect(await s.verify((await eng.extractPublicKey()).bytes), isTrue);
    expect(await s.verify(opPub), isFalse);
    expect(ReceiptQr.fromFields(s.fields)!.ticketNo, 'STE-07');
  });
}
