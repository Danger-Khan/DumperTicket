// Author::ImaadUllahKhanYameen
// Admin rules with a change log, feature switches, load and cost, file import,
// record checks and backup. Everything stays on the phone.
import 'dart:convert';

import 'package:drift/drift.dart';

import '../core/analysis/record_checks.dart' as checks;
import '../core/crypto/pin.dart';
import '../core/loads/loads.dart';
import '../core/time/pk_time.dart';
import 'data/engineer_db.dart';
import 'ticket_service.dart';

/// Features that exist. The offline map is not built, so it has no switch.
const featureNames = {
  'load_cost': 'Load and cost',
  'record_checks': 'Record checks',
  'sensors': 'Weighbridge / telemetry file import',
};

const backupApp = 'dumper-ticket-engineer';

class BackupError implements Exception {
  const BackupError(this.message);
  final String message;
  @override
  String toString() => message;
}

class ImportResult {
  const ImportResult(this.read, this.matched, this.skipped);
  final int read;
  final int matched;
  final int skipped;
}

extension Admin on TicketService {
  Future<void> _log(String name, String? from, String to) => db.into(db.adminLog).insert(AdminLogCompanion.insert(
      at: DateTime.now(), setting: name, oldValue: Value(from), newValue: Value(to)));

  /// Saves a rule and notes the change. Nothing is logged when the value is the same.
  Future<void> changeSetting(String key, String value) async {
    final old = await setting(key);
    if (old == value) return;
    await put(key, value);
    await _log(key, old, value);
  }

  Future<String> feature(String name) async =>
      (await (db.select(db.featureSwitches)..where((f) => f.feature.equals(name))).getSingleOrNull())?.state ?? 'off';

  Future<bool> featureOn(String name) async => await feature(name) != 'off';

  Future<void> setFeature(String name, String state) async {
    final old = await feature(name);
    if (old == state) return;
    await db.into(db.featureSwitches).insertOnConflictUpdate(FeatureSwitchesCompanion(feature: Value(name), state: Value(state)));
    await _log(name, old, state);
  }

  Future<void> setExitPoint(double lat, double lng) async {
    await db.update(db.site).write(SiteCompanion(exitLat: Value(lat), exitLng: Value(lng)));
    await _log('exit_point', null, '${lat.toStringAsFixed(5)},${lng.toStringAsFixed(5)}');
  }

  Future<void> setRadius(int metres) async {
    final old = (await site())!.radiusM;
    if (old == metres) return;
    await db.update(db.site).write(SiteCompanion(radiusM: Value(metres)));
    await _log('radius_m', '$old', '$metres');
  }

  Future<void> setSiteName(String name) async {
    final old = (await site())!.name;
    if (old == name) return;
    await db.update(db.site).write(SiteCompanion(name: Value(name)));
    await _log('site_name', old, name);
  }

  Future<void> changePin(String pin) async {
    await put('pin', (await hashPin(pin)).encode());
    await _log('pin', null, 'changed');
  }

  // ---- load and cost ----

  Future<LoadSettings> loadSettings() async {
    double number(String? v, double fallback) => double.tryParse(v ?? '') ?? fallback;
    return LoadSettings(
      capacityM3: number(await setting('capacity_m3'), 10),
      densityTpm3: number(await setting('density'), 1.6),
      rateType: RateType.values.asNameMap()[await setting('rate_type')] ?? RateType.perTrip,
      rate: number(await setting('rate'), 0),
    );
  }

  Future<Load?> loadFor(int ticketId) =>
      (db.select(db.loads)..where((l) => l.ticketId.equals(ticketId))).getSingleOrNull();

  /// The fill picture tapped at the scan. A weighed load is kept over the estimate.
  Future<void> saveFill(int ticketId, double fill) async {
    final old = await loadFor(ticketId);
    if (old != null && old.source == 'file') {
      await (db.update(db.loads)..where((l) => l.ticketId.equals(ticketId))).write(LoadsCompanion(fill: Value(fill)));
      return;
    }
    final f = estimateLoad(fill, await loadSettings());
    await db.into(db.loads).insertOnConflictUpdate(LoadsCompanion(
        ticketId: Value(ticketId),
        source: const Value('estimate'),
        fill: Value(fill),
        m3: Value(f.m3),
        tonnes: Value(f.tonnes),
        costPkr: Value(f.costPkr)));
  }

  /// Imports a CSV or JSON file and matches it to tickets by plate and time.
  Future<ImportResult> importReadings(String fileName, String content) async {
    final file = parseReadings(content);
    final settings = await loadSettings();
    return db.transaction(() async {
      // The same reading imported twice is ignored.
      final known = {for (final r in await db.select(db.telemetryRows).get()) '${r.plate}|${r.at.millisecondsSinceEpoch}'};
      final fresh = [
        for (final r in file.readings)
          if (known.add('${r.plate}|${r.at.millisecondsSinceEpoch}')) r
      ];
      final used = {for (final r in await db.select(db.telemetryRows).get()) ?r.matchedTicketId};
      final tickets = [for (final t in await ticketsFor('')) TicketRef(t.id, t.plate, t.scanAt)];
      final matches = matchReadings(fresh, tickets, used: used);
      for (var i = 0; i < fresh.length; i++) {
        final r = fresh[i], id = matches[i];
        await db.into(db.telemetryRows).insert(TelemetryRowsCompanion.insert(
            fileName: fileName, plate: r.plate, at: r.at, weightKg: Value(r.weightKg), matchedTicketId: Value(id)));
        if (id == null) continue;
        final f = weighedLoad(r.weightKg, settings);
        await db.into(db.loads).insertOnConflictUpdate(LoadsCompanion(
            ticketId: Value(id),
            source: const Value('file'),
            fill: Value((await loadFor(id))?.fill),
            m3: Value(f.m3),
            tonnes: Value(f.tonnes),
            costPkr: Value(f.costPkr)));
      }
      return ImportResult(fresh.length, matches.length, file.skipped + file.readings.length - fresh.length);
    });
  }

  // ---- record checks ----

  Future<List<checks.OperatorRisk>> riskReport() async {
    final s = (await site())!;
    final load = await loadSettings();
    final loads = {for (final l in await db.select(db.loads).get()) l.ticketId: l};
    final trips = [
      for (final t in await ticketsFor(''))
        checks.TripRecord(
            ticketNo: t.ticketNo,
            opId: t.opId,
            scanAt: t.scanAt,
            opLat: t.opLat,
            opLng: t.opLng,
            fill: loads[t.id]?.fill,
            weightKg: loads[t.id]?.source == 'file' ? (loads[t.id]!.tonnes ?? 0) * 1000 : null)
    ];
    final refusals = [
      for (final f in await db.select(db.failedScans).get())
        if (f.opId != null) checks.Refusal(opId: f.opId!, at: f.at, reason: f.reason)
    ];
    return checks.checkRecords(
        trips,
        refusals,
        checks.CheckRules(
          minCycle: Duration(minutes: await numberSetting('min_cycle_min', 20)),
          workStartHour: await numberSetting('work_start', 6),
          workEndHour: await numberSetting('work_end', 20),
          capacityKg: load.capacityM3 * load.densityTpm3 * 1000,
          siteLat: s.exitLat,
          siteLng: s.exitLng,
          siteRadiusM: s.radiusM.toDouble(),
        ));
  }

  // ---- backup ----

  /// All records as JSON. The private key and the PIN are never included.
  Future<String> exportBackup({DateTime? now}) async {
    final at = now ?? DateTime.now();
    final data = {
      'app': backupApp,
      'v': 1,
      'made': formatPkIso(at),
      'site': (await site())!.toJson(),
      'operators': [
        for (final o in await db.select(db.operators).get()) {...o.toJson(), 'publicKey': base64Encode(o.publicKey)}
      ],
      'tickets': [for (final t in await ticketsFor('')) t.toJson()],
      'failedScans': [for (final f in await db.select(db.failedScans).get()) f.toJson()],
      'settings': [
        for (final s in await db.select(db.settings).get())
          if (s.key != 'pin' && s.key != 'fingerprint') s.toJson()
      ],
      'adminLog': [for (final a in await db.select(db.adminLog).get()) a.toJson()],
      'features': [for (final f in await db.select(db.featureSwitches).get()) f.toJson()],
      'loads': [for (final l in await db.select(db.loads).get()) l.toJson()],
      'readings': [for (final r in await db.select(db.telemetryRows).get()) r.toJson()],
    };
    return jsonEncode(data);
  }

  Future<void> noteBackup({DateTime? now}) => put('last_backup', pkDayKey(now ?? DateTime.now()));

  /// Replaces this phone's records with a backup. This phone keeps its own key and PIN.
  /// Nothing changes if the file is not a good backup or its tickets were altered.
  Future<int> restoreBackup(String content) async {
    final SiteData siteRow;
    final List<Operator> ops;
    final List<Ticket> tickets;
    final List<FailedScan> failed;
    final List<Setting> settings;
    final List<AdminLogData> log;
    final List<FeatureSwitche> features;
    final List<Load> loads;
    final List<TelemetryRow> readings;
    try {
      final d = jsonDecode(content) as Map<String, dynamic>;
      if (d['app'] != backupApp || d['v'] != 1) throw const BackupError('That is not a Site Engineer backup.');
      List<Map<String, dynamic>> rows(String k) => [for (final e in d[k] as List) Map<String, dynamic>.from(e as Map)];
      siteRow = SiteData.fromJson(Map<String, dynamic>.from(d['site'] as Map));
      ops = [
        for (final o in rows('operators')) Operator.fromJson({...o, 'publicKey': base64Decode(o['publicKey'] as String)})
      ];
      tickets = rows('tickets').map(Ticket.fromJson).toList()..sort((a, b) => a.id.compareTo(b.id));
      failed = rows('failedScans').map(FailedScan.fromJson).toList();
      settings = rows('settings').map(Setting.fromJson).where((s) => s.key != 'pin' && s.key != 'fingerprint').toList();
      log = rows('adminLog').map(AdminLogData.fromJson).toList();
      features = rows('features').map(FeatureSwitche.fromJson).toList();
      loads = rows('loads').map(Load.fromJson).toList();
      readings = rows('readings').map(TelemetryRow.fromJson).toList();
    } on BackupError {
      rethrow;
    } catch (_) {
      throw const BackupError('That is not a Site Engineer backup, or the file is damaged.');
    }

    await db.transaction(() async {
      await db.delete(db.loads).go();
      await db.delete(db.telemetryRows).go();
      await db.delete(db.flags).go();
      await db.delete(db.tickets).go();
      await db.delete(db.operators).go();
      await db.delete(db.failedScans).go();
      await db.delete(db.adminLog).go();
      await db.delete(db.featureSwitches).go();
      await (db.delete(db.settings)..where((s) => s.key.isNotIn(['pin', 'fingerprint']))).go();
      await db.delete(db.site).go();
      await db.into(db.site).insert(siteRow);
      await db.batch((b) {
        b.insertAll(db.operators, ops);
        b.insertAll(db.tickets, tickets);
        b.insertAll(db.failedScans, failed);
        b.insertAll(db.settings, settings);
        b.insertAll(db.adminLog, log);
        b.insertAll(db.featureSwitches, features);
        b.insertAll(db.loads, loads);
        b.insertAll(db.telemetryRows, readings);
      });
      // A changed or missing ticket undoes the whole restore.
      if (await checkChain() >= 0) throw const BackupError('The tickets in this file were changed. Nothing was restored.');
    });
    await _log('restore', null, '${tickets.length} tickets');
    return tickets.length;
  }
}
