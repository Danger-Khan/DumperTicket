// Author::ImaadUllahKhanYameen
// Site Engineer database (drift / SQLite). Tables follow docs/01_spec.md "Data tables".
// After editing, regenerate: dart run build_runner build --delete-conflicting-outputs
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'engineer_db.g.dart';

/// One row: this phone's site.
class Site extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get code => text().withLength(min: 2, max: 6)(); // STE
  TextColumn get name => text()();
  RealColumn get exitLat => real().nullable()();
  RealColumn get exitLng => real().nullable()();
  IntColumn get radiusM => integer().withDefault(const Constant(150))();
  TextColumn get counterDay => text().nullable()(); // pkDayKey of the counter below
  IntColumn get counter => integer().withDefault(const Constant(0))(); // last ticket no. that day

  @override
  Set<Column> get primaryKey => {id};
}

class Operators extends Table {
  TextColumn get opId => text()();
  TextColumn get name => text()();
  TextColumn get plate => text()();
  BlobColumn get publicKey => blob()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  DateTimeColumn get registeredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {opId};
}

class Tickets extends Table {
  IntColumn get id => integer().autoIncrement()(); // saving order, used by the hash chain
  TextColumn get dayKey => text()(); // 2026-12-02 (Pakistan time)
  TextColumn get ticketNo => text()(); // STE-07
  TextColumn get opId => text().references(Operators, #opId)();
  TextColumn get plate => text()();
  DateTimeColumn get qrAt => dateTime()();
  DateTimeColumn get scanAt => dateTime()(); // official exit time
  TextColumn get nonce => text()();
  RealColumn get opLat => real().nullable()();
  RealColumn get opLng => real().nullable()();
  RealColumn get engLat => real().nullable()();
  RealColumn get engLng => real().nullable()();
  IntColumn get distanceM => integer().nullable()();
  TextColumn get rawQr => text()(); // the signed trip QR, so the ticket can be re-verified
  TextColumn get prevHash => text()();
  TextColumn get hash => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {dayKey, ticketNo},
        {opId, nonce}, // check 4: a QR can't make two tickets
      ];
}

class FailedScans extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get at => dateTime()();
  TextColumn get reason => text()(); // ScanFailure.name
  TextColumn get opId => text().nullable()();
  TextColumn get plate => text().nullable()();
}

/// Key/value settings: theme, language, last backup time, QR validity, …
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Every Admin change, with its time (spec: "Each Admin change is saved in a change log").
class AdminLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get at => dateTime()();
  TextColumn get setting => text()();
  TextColumn get oldValue => text().nullable()();
  TextColumn get newValue => text().nullable()();
}

/// Dormant modules. All Off by default; turned on per site in Admin → Feature lab.
class FeatureSwitches extends Table {
  TextColumn get feature => text()(); // gps, map, load_cost, record_checks, sensors
  TextColumn get state => text().withDefault(const Constant('off'))(); // gps: off / record / enforce

  @override
  Set<Column> get primaryKey => {feature};
}

// ---- dormant tables (empty until their feature is switched on) ----

class Loads extends Table {
  IntColumn get ticketId => integer().references(Tickets, #id)();
  TextColumn get source => text()(); // sensor, file, estimate
  RealColumn get fill => real().nullable()(); // 0, .5, .75, 1
  RealColumn get m3 => real().nullable()();
  RealColumn get tonnes => real().nullable()();
  RealColumn get costPkr => real().nullable()();

  @override
  Set<Column> get primaryKey => {ticketId};
}

class SensorDevices extends Table {
  TextColumn get name => text()();
  TextColumn get plate => text()();
  BlobColumn get pairingKey => blob()();
  TextColumn get lastReading => text().nullable()();
  IntColumn get battery => integer().nullable()();

  @override
  Set<Column> get primaryKey => {name};
}

class TelemetryRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fileName => text()();
  TextColumn get plate => text()();
  DateTimeColumn get at => dateTime()();
  RealColumn get weightKg => real().nullable()();
  IntColumn get matchedTicketId => integer().nullable().references(Tickets, #id)();
}

class Flags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()();
  IntColumn get ticketId => integer().nullable().references(Tickets, #id)();
  TextColumn get opId => text().nullable()();
  TextColumn get reason => text()();
  IntColumn get score => integer()();
  BoolColumn get reviewed => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [
  Site,
  Operators,
  Tickets,
  FailedScans,
  Settings,
  AdminLog,
  FeatureSwitches,
  Loads,
  SensorDevices,
  TelemetryRows,
  Flags,
])
class EngineerDb extends _$EngineerDb {
  EngineerDb([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'engineer'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          for (final f in ['gps', 'map', 'load_cost', 'record_checks', 'sensors']) {
            await into(featureSwitches).insert(FeatureSwitchesCompanion.insert(feature: f));
          }
        },
        beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
      );

  Future<Operator?> findOperator(String opId) =>
      (select(operators)..where((o) => o.opId.equals(opId))).getSingleOrNull();

  Future<bool> nonceSeen(String opId, String nonce) async {
    final q = select(tickets)..where((t) => t.opId.equals(opId) & t.nonce.equals(nonce));
    return (await q.getSingleOrNull()) != null;
  }

  Future<Ticket?> lastTicket() =>
      (select(tickets)..orderBy([(t) => OrderingTerm.desc(t.id)])..limit(1)).getSingleOrNull();

  Future<List<Ticket>> ticketsForDay(String dayKey) =>
      (select(tickets)..where((t) => t.dayKey.equals(dayKey))..orderBy([(t) => OrderingTerm.asc(t.scanAt)])).get();
}
