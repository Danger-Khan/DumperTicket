// Author::ImaadUllahKhanYameen
// Dumper Operator database (drift / SQLite). Small on purpose.
// After editing, regenerate: dart run build_runner build --delete-conflicting-outputs
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'operator_db.g.dart';

/// One row: this operator, and the site they joined (from the site QR).
class MyProfile extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get opId => text()();
  TextColumn get name => text()();
  TextColumn get plate => text()();
  BlobColumn get publicKey => blob()(); // private key is in secure storage only
  TextColumn get pinHash => text().nullable()(); // PinHash.encode()
  IntColumn get pinFailures => integer().withDefault(const Constant(0))();
  TextColumn get siteCode => text().nullable()();
  TextColumn get siteName => text().nullable()();
  RealColumn get siteLat => real().nullable()();
  RealColumn get siteLng => real().nullable()();
  IntColumn get siteRadiusM => integer().nullable()();
  IntColumn get clockOffsetS => integer().withDefault(const Constant(0))(); // learned from receipts

  @override
  Set<Column> get primaryKey => {id};
}

/// Engineer public keys this phone has trusted. Old keys stay, so receipts
/// made before an engineer's phone change still verify.
class SiteKeys extends Table {
  TextColumn get siteCode => text()();
  BlobColumn get publicKey => blob()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {siteCode, publicKey};
}

class MyTrips extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get qrAt => dateTime()();
  TextColumn get nonce => text().unique()();
  RealColumn get lat => real().nullable()();
  RealColumn get lng => real().nullable()();
  // Filled when the receipt QR is scanned:
  TextColumn get ticketNo => text().nullable()();
  DateTimeColumn get exitAt => dateTime().nullable()();
  TextColumn get rawReceipt => text().nullable()();
}

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [MyProfile, SiteKeys, MyTrips, Settings])
class OperatorDb extends _$OperatorDb {
  OperatorDb([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'operator'));

  @override
  int get schemaVersion => 1;

  Future<MyProfileData?> profile() => select(myProfile).getSingleOrNull();

  Future<MyTrip?> tripByNonce(String nonce) =>
      (select(myTrips)..where((t) => t.nonce.equals(nonce))).getSingleOrNull();

  Future<List<MyTrip>> tripsSince(DateTime fromUtc) =>
      (select(myTrips)..where((t) => t.qrAt.isBiggerOrEqualValue(fromUtc))..orderBy([(t) => OrderingTerm.desc(t.qrAt)])).get();
}
