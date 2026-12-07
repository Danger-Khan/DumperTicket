// Author::ImaadUllahKhanYameen
// Operator actions: setup, join a site, make a trip QR, accept a receipt.
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';

import '../core/crypto/pin.dart';
import '../core/geo/geo.dart';
import '../core/qr/payloads.dart';
import '../core/qr/signed_qr.dart';
import 'data/operator_db.dart';

class TripMade {
  const TripMade(this.qr, this.madeAt);
  final String qr;
  final DateTime madeAt; // this phone's own clock, for the countdown
}

class OperatorService {
  OperatorService(this.db);
  final OperatorDb db;

  Future<String?> setting(String key) async =>
      (await (db.select(db.settings)..where((s) => s.key.equals(key))).getSingleOrNull())?.value;

  Future<void> put(String key, String value) =>
      db.into(db.settings).insertOnConflictUpdate(SettingsCompanion(key: Value(key), value: Value(value)));

  /// 'r' record only, 'e' enforce, '' off. Learned from the site QR.
  Future<String> gpsMode() async => await setting('gps_mode') ?? '';

  Future<int> validMinutes() async => int.tryParse(await setting('qr_valid_min') ?? '') ?? 5;

  /// Whether [fix] is inside the site area; null when the site point is unknown.
  Future<bool?> inSite(GeoFix fix) async {
    final p = await db.profile();
    final lat = p?.siteLat, lng = p?.siteLng;
    if (lat == null || lng == null) return null;
    return distanceM(lat, lng, fix.lat, fix.lng) <= (p!.siteRadiusM ?? 150);
  }

  Future<void> changePin(String pin) async =>
      db.update(db.myProfile).write(MyProfileCompanion(pinHash: Value((await hashPin(pin)).encode())));

  Future<void> saveProfile({
    required String opId,
    required String name,
    required String plate,
    required String pin,
    required List<int> publicKey,
  }) async {
    final hash = await hashPin(pin);
    await db.into(db.myProfile).insertOnConflictUpdate(MyProfileCompanion.insert(
          id: const Value(1),
          opId: opId,
          name: name,
          plate: plate,
          publicKey: Uint8List.fromList(publicKey),
          pinHash: Value(hash.encode()),
        ));
  }

  Future<String> registrationQr(MyProfileData p, SimpleKeyPair key) =>
      signFields(RegQr(opId: p.opId, name: p.name, plate: p.plate, publicKey: p.publicKey).toFields(), key);

  /// Accepts the engineer's site QR. It must be signed by the key it carries.
  Future<bool> joinSite(String raw) async {
    final s = SignedText.tryParse(raw);
    final site = s == null ? null : SiteQr.fromFields(s.fields);
    if (s == null || site == null || !await s.verify(site.publicKey)) return false;
    await db.transaction(() async {
      await db.update(db.myProfile).write(MyProfileCompanion(
          siteCode: Value(site.siteCode),
          siteName: Value(site.siteName),
          siteLat: Value(site.lat),
          siteLng: Value(site.lng),
          siteRadiusM: Value(site.radiusM)));
      await put('gps_mode', site.gpsMode ?? '');
      await put('qr_valid_min', '${site.validMinutes ?? 5}');
      await db.into(db.siteKeys).insertOnConflictUpdate(SiteKeysCompanion.insert(
          siteCode: site.siteCode, publicKey: Uint8List.fromList(site.publicKey), addedAt: DateTime.now()));
    });
    return true;
  }

  Future<TripMade> makeTrip(MyProfileData p, SimpleKeyPair key, {DateTime? now, GeoFix? gps}) async {
    final phoneNow = now ?? DateTime.now();
    final corrected = phoneNow.toUtc().add(Duration(seconds: p.clockOffsetS));
    final nonce = newNonce();
    final qr = await signFields(
        TripQr(siteCode: p.siteCode!, opId: p.opId, plate: p.plate, generatedAt: corrected, nonce: nonce, gps: gps).toFields(), key);
    await db.into(db.myTrips).insert(
        MyTripsCompanion.insert(qrAt: corrected, nonce: nonce, lat: Value(gps?.lat), lng: Value(gps?.lng)));
    return TripMade(qr, phoneNow);
  }

  /// Saves the ticket number if the receipt is genuine and belongs to one of my trips.
  Future<ReceiptQr?> acceptReceipt(String raw, {DateTime? now}) async {
    final s = SignedText.tryParse(raw);
    final r = s == null ? null : ReceiptQr.fromFields(s.fields);
    final p = await db.profile();
    if (s == null || r == null || p == null || r.opId != p.opId || r.siteCode != p.siteCode) return null;
    final keys = await (db.select(db.siteKeys)..where((k) => k.siteCode.equals(r.siteCode))).get();
    var genuine = false;
    for (final k in keys) {
      genuine = genuine || await s.verify(k.publicKey);
    }
    final trip = await db.tripByNonce(r.nonce);
    if (!genuine || trip == null || trip.ticketNo != null) return null;
    await (db.update(db.myTrips)..where((t) => t.id.equals(trip.id)))
        .write(MyTripsCompanion(ticketNo: Value(r.ticketNo), exitAt: Value(r.exitAt), rawReceipt: Value(raw.trim())));
    // Learn a badly wrong phone clock from the engineer's time. Small gaps are just scanning delay.
    final diff = r.exitAt.difference((now ?? DateTime.now()).toUtc()).inSeconds;
    await db.update(db.myProfile).write(MyProfileCompanion(clockOffsetS: Value(diff.abs() > 90 ? diff : 0)));
    return r;
  }
}
