// Author::ImaadUllahKhanYameen
// GPS, loads, file import, record checks, backup and admin log.
import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:drift/native.dart';
import 'package:dumper_ticket/core/analysis/record_checks.dart' as checks;
import 'package:dumper_ticket/core/checks/trip_checks.dart';
import 'package:dumper_ticket/core/geo/geo.dart';
import 'package:dumper_ticket/core/loads/loads.dart';
import 'package:dumper_ticket/engineer/admin_service.dart';
import 'package:dumper_ticket/engineer/data/engineer_db.dart';
import 'package:dumper_ticket/engineer/ticket_service.dart';
import 'package:dumper_ticket/operator/data/operator_db.dart';
import 'package:dumper_ticket/operator/operator_service.dart';
import 'package:flutter_test/flutter_test.dart';

const exit = GeoFix(lat: 34.01500, lng: 71.52400, accuracyM: 8, mocked: false);
const near = GeoFix(lat: 34.01520, lng: 71.52410, accuracyM: 10, mocked: false);
const far = GeoFix(lat: 34.03000, lng: 71.52400, accuracyM: 10, mocked: false);
final t0 = DateTime.utc(2026, 12, 4, 7); // 12:00 in Pakistan

class Pair {
  late TicketService eng;
  late OperatorService op;
  late SimpleKeyPair engKey, opKey;

  static Future<Pair> make() async {
    final p = Pair()
      ..eng = TicketService(EngineerDb(NativeDatabase.memory()))
      ..op = OperatorService(OperatorDb(NativeDatabase.memory()))
      ..engKey = await Ed25519().newKeyPair()
      ..opKey = await Ed25519().newKeyPair();
    await p.eng.setupSite(code: 'STE', name: 'Site A', pin: '1234');
    await p.op.saveProfile(
        opId: 'OP-1', name: 'Gul', plate: 'LES-1', pin: '1234', publicKey: (await p.opKey.extractPublicKey()).bytes);
    await p.eng.saveOperator((await p.eng.readRegistration(await p.op.registrationQr((await p.op.db.profile())!, p.opKey)))!);
    await p.join();
    return p;
  }

  Future<void> join() async => expect(await op.joinSite(await eng.siteQr((await eng.site())!, engKey)), isTrue);

  Future<ScanOutcome> trip(DateTime at, {GeoFix? operatorGps, GeoFix? engineerGps}) async {
    final made = await op.makeTrip((await op.db.profile())!, opKey, now: at, gps: operatorGps);
    return eng.record(made.qr, now: at.add(const Duration(seconds: 20)), engineerGps: engineerGps);
  }

  Future<void> close() async {
    await eng.db.close();
    await op.db.close();
  }
}

void main() {
  test('GPS: off keeps nothing, record only saves, enforce refuses', () async {
    final p = await Pair.make();
    expect(await p.op.gpsMode(), '');
    final off = await p.trip(t0, operatorGps: near, engineerGps: exit);
    expect(off.ticket!.opLat, isNull);
    expect(off.ticket!.distanceM, isNull);

    await p.eng.setExitPoint(exit.lat, exit.lng);
    await p.eng.setFeature('gps', 'record');
    await p.join();
    expect(await p.op.gpsMode(), 'r');
    expect(await p.op.inSite(near), isTrue);
    expect(await p.op.inSite(far), isFalse);
    final saved = await p.trip(t0.add(const Duration(hours: 1)), operatorGps: far, engineerGps: exit);
    expect(saved.ticket!.distanceM, greaterThan(1000));

    await p.eng.setFeature('gps', 'enforce');
    await p.join();
    expect(await p.op.gpsMode(), 'e');
    expect((await p.trip(t0.add(const Duration(hours: 2)), engineerGps: exit)).failure, ScanFailure.gpsMissing);
    expect((await p.trip(t0.add(const Duration(hours: 3)), operatorGps: far, engineerGps: exit)).failure,
        ScanFailure.operatorOffSite);
    expect((await p.trip(t0.add(const Duration(hours: 4)), operatorGps: near, engineerGps: exit)).ticket, isNotNull);
    expect(await p.eng.checkChain(), -1);
    await p.close();
  });

  test('QR validity set by the engineer is used and sent to the operator', () async {
    final p = await Pair.make();
    await p.eng.changeSetting('qr_valid_min', '10');
    await p.join();
    expect(await p.op.validMinutes(), 10);
    final made = await p.op.makeTrip((await p.op.db.profile())!, p.opKey, now: t0);
    expect((await p.eng.record(made.qr, now: t0.add(const Duration(minutes: 8)))).ticket, isNotNull);
    await p.close();
  });

  test('load estimate, cost and weighbridge file matching', () async {
    const s = LoadSettings(rateType: RateType.perTonne, rate: 100);
    expect(estimateLoad(0.5, s).tonnes, closeTo(8, 1e-9));
    expect(estimateLoad(1, s).costPkr, closeTo(1600, 1e-9));
    final file = parseReadings('﻿plate,time,weight_kg\r\nles-1,2026-12-04 12:03,12000\r\nbad,line,x\r\n');
    expect(file.readings.single.plate, 'LES-1');
    expect(file.readings.single.at, DateTime.utc(2026, 12, 4, 7, 3));
    expect(file.skipped, 1);
    expect(parseReadings('[{"plate":"LES-1","time":"2026-12-04T07:00:00Z","weight_kg":5}]').readings.single.at, t0);
    expect(() => parseReadings('a,b\n1,2'), throwsFormatException);

    final p = await Pair.make();
    final first = (await p.trip(t0)).ticket!;
    await p.eng.saveFill(first.id, 1);
    expect((await p.eng.loadFor(first.id))!.source, 'estimate');
    const csv = 'plate,time,weight_kg\nLES-1,2026-12-04 12:05,6000\nLES-1,2026-12-04 15:00,9000';
    final r = await p.eng.importReadings('w.csv', csv);
    expect((r.read, r.matched), (2, 1));
    final load = (await p.eng.loadFor(first.id))!;
    expect((load.source, load.tonnes, load.fill), ('file', 6.0, 1.0));
    expect((await p.eng.riskReport()).single.flags.single.type, checks.FlagType.loadMismatch,
        reason: 'marked full but weighed under half of capacity');
    await p.eng.saveFill(first.id, 0.5);
    expect((await p.eng.loadFor(first.id))!.tonnes, 6.0, reason: 'a weighed load beats the estimate');
    expect((await p.eng.importReadings('w.csv', csv)).read, 0, reason: 'importing twice adds nothing');
    expect(await p.eng.riskReport(), isEmpty);
    await p.close();
  });

  test('record checks flag short cycles, odd hours and repeated refusals', () {
    final trips = [
      checks.TripRecord(ticketNo: 'STE-01', opId: 'OP-1', scanAt: t0),
      checks.TripRecord(ticketNo: 'STE-02', opId: 'OP-1', scanAt: t0.add(const Duration(minutes: 5))),
      checks.TripRecord(ticketNo: 'STE-03', opId: 'OP-2', scanAt: DateTime.utc(2026, 12, 4, 22)),
    ];
    final refused = [for (var i = 0; i < 3; i++) checks.Refusal(opId: 'OP-1', at: t0, reason: 'tooOld')];
    final out = checks.checkRecords(trips, refused, const checks.CheckRules());
    final one = out.firstWhere((r) => r.opId == 'OP-1');
    expect(one.flags.map((f) => f.type).toSet(),
        {checks.FlagType.shortCycle, checks.FlagType.manyRejections, checks.FlagType.clockGames});
    expect(one.score, 60);
    expect(out.firstWhere((r) => r.opId == 'OP-2').flags.single.type, checks.FlagType.oddHours);
    expect(checks.checkRecords(const [], const [], const checks.CheckRules()), isEmpty);
  });

  test('backup restores on a new phone, without the key or PIN, and refuses edits', () async {
    final p = await Pair.make();
    await p.trip(t0);
    await p.trip(t0.add(const Duration(hours: 1)));
    await p.eng.setFeature('load_cost', 'on');
    final backup = await p.eng.exportBackup();
    final data = jsonDecode(backup) as Map<String, dynamic>;
    expect((data['settings'] as List).map((s) => (s as Map)['key']), isNot(contains('pin')));
    expect(backup.toLowerCase(), isNot(contains('seed')));

    final other = TicketService(EngineerDb(NativeDatabase.memory()));
    await other.setupSite(code: 'NEW', name: 'Empty', pin: '9999');
    final pin = await other.setting('pin');
    expect(await other.restoreBackup(backup), 2);
    expect((await other.site())!.name, 'Site A');
    expect((await other.ticketsFor('')).length, 2);
    expect(await other.setting('pin'), pin, reason: 'the new phone keeps its own PIN');
    expect(await other.featureOn('load_cost'), isTrue);
    expect(await other.checkChain(), -1);

    (data['tickets'] as List).removeAt(0);
    await expectLater(other.restoreBackup(jsonEncode(data)), throwsA(isA<BackupError>()));
    expect((await other.ticketsFor('')).length, 2, reason: 'a refused restore changes nothing');
    await expectLater(other.restoreBackup('not json'), throwsA(isA<BackupError>()));
    await expectLater(other.restoreBackup('{"app":"x","v":1}'), throwsA(isA<BackupError>()));
    await other.db.close();
    await p.close();
  });

  test('admin changes are logged once', () async {
    final p = await Pair.make();
    await p.eng.changeSetting('clock_tol_min', '3');
    await p.eng.changeSetting('clock_tol_min', '3');
    await p.eng.setFeature('record_checks', 'on');
    final log = await p.eng.db.select(p.eng.db.adminLog).get();
    expect(log.map((l) => l.setting), ['clock_tol_min', 'record_checks']);
    await p.close();
  });
}
