// Author::ImaadUllahKhanYameen
// The checks the Site Engineer app runs on every scanned trip QR.
// Pure Dart: no Flutter, no database. The caller passes look-ups in, so every
// check can be unit-tested (test/trip_checks_test.dart).
import '../geo/geo.dart';
import '../qr/payloads.dart';
import '../qr/signed_qr.dart';

enum GpsMode { off, recordOnly, enforce }

/// Why a scan was refused. Each maps to one plain-language message in the UI.
enum ScanFailure {
  unreadable, // not a Dumper Ticket trip QR
  otherSite, // made for another site
  notRegistered, // check 2
  badSignature, // check 1
  inactive, // check 2
  plateMismatch, // check 2: plate differs from the registered one
  tooOld, // check 3 (also: operator clock slow)
  clockAhead, // check 5 (operator clock fast)
  reused, // check 4
  gpsMissing, // Enforce: QR has no GPS
  gpsMocked, // check 6/7: fake GPS on either phone
  gpsWeak, // accuracy worse than the limit
  operatorOffSite, // check 6
  engineerOffSite, // check 7
  phonesTooFar, // check 7
}

class SiteRules {
  const SiteRules({
    required this.siteCode,
    this.qrValidity = const Duration(minutes: 5),
    this.clockTolerance = const Duration(minutes: 2),
    this.gpsMode = GpsMode.off,
    this.siteLat,
    this.siteLng,
    this.siteRadiusM = 150,
    this.maxPhoneDistanceM = 100,
    this.maxAccuracyM = 50,
  });

  final String siteCode;
  final Duration qrValidity;
  final Duration clockTolerance;
  final GpsMode gpsMode;
  final double? siteLat;
  final double? siteLng;
  final double siteRadiusM;
  final double maxPhoneDistanceM;
  final double maxAccuracyM;
}

class KnownOperator {
  const KnownOperator({required this.opId, required this.plate, required this.publicKey, required this.active});

  final String opId;
  final String plate;
  final List<int> publicKey;
  final bool active;
}

sealed class ScanResult {
  const ScanResult();
}

class ScanAccepted extends ScanResult {
  const ScanAccepted({required this.trip, required this.rawQr, required this.scanAt, this.engineerGps, this.distanceM});

  final TripQr trip;
  final String rawQr; // store this with the ticket so it can be re-verified later
  final DateTime scanAt;
  final GeoFix? engineerGps;
  final int? distanceM;
}

class ScanRejected extends ScanResult {
  const ScanRejected(this.reason, {this.opId, this.plate});

  final ScanFailure reason;
  final String? opId; // filled when readable, for the failed-scan log
  final String? plate;
}

/// Runs every check in a fixed order and stops at the first failure.
///
/// [engineerGps] is the engineer phone's own fix at scan time (null when GPS
/// is Off or no fix). [nonceSeen] must answer for the pair (opId, nonce).
Future<ScanResult> checkTripQr({
  required String raw,
  required DateTime scanAt,
  required SiteRules rules,
  required Future<KnownOperator?> Function(String opId) findOperator,
  required Future<bool> Function(String opId, String nonce) nonceSeen,
  GeoFix? engineerGps,
}) async {
  final signed = SignedText.tryParse(raw);
  final trip = signed == null ? null : TripQr.fromFields(signed.fields);
  if (signed == null || trip == null) return const ScanRejected(ScanFailure.unreadable);

  ScanRejected fail(ScanFailure r) => ScanRejected(r, opId: trip.opId, plate: trip.plate);

  if (trip.siteCode != rules.siteCode) return fail(ScanFailure.otherSite);

  final op = await findOperator(trip.opId);
  if (op == null) return fail(ScanFailure.notRegistered);
  if (!await signed.verify(op.publicKey)) return fail(ScanFailure.badSignature); // 1
  if (!op.active) return fail(ScanFailure.inactive); // 2
  if (op.plate != trip.plate) return fail(ScanFailure.plateMismatch); // 2

  final age = scanAt.toUtc().difference(trip.generatedAt);
  if (-age > rules.clockTolerance) return fail(ScanFailure.clockAhead); // 5
  if (age > rules.qrValidity) return fail(ScanFailure.tooOld); // 3
  if (await nonceSeen(trip.opId, trip.nonce)) return fail(ScanFailure.reused); // 4

  int? distance;
  final g = trip.gps;
  if (g != null && engineerGps != null) {
    distance = distanceM(g.lat, g.lng, engineerGps.lat, engineerGps.lng).round();
  }

  if (rules.gpsMode == GpsMode.enforce) {
    if (g == null || engineerGps == null) return fail(ScanFailure.gpsMissing);
    if (g.mocked || engineerGps.mocked) return fail(ScanFailure.gpsMocked);
    if (g.accuracyM > rules.maxAccuracyM || engineerGps.accuracyM > rules.maxAccuracyM) {
      return fail(ScanFailure.gpsWeak);
    }
    final sLat = rules.siteLat, sLng = rules.siteLng;
    if (sLat != null && sLng != null) {
      if (distanceM(sLat, sLng, g.lat, g.lng) > rules.siteRadiusM) return fail(ScanFailure.operatorOffSite); // 6
      if (distanceM(sLat, sLng, engineerGps.lat, engineerGps.lng) > rules.siteRadiusM) {
        return fail(ScanFailure.engineerOffSite); // 7
      }
    }
    if (distance! > rules.maxPhoneDistanceM) return fail(ScanFailure.phonesTooFar); // 7
  }

  return ScanAccepted(
    trip: trip,
    rawQr: raw.trim(),
    scanAt: scanAt.toUtc(),
    engineerGps: rules.gpsMode == GpsMode.off ? null : engineerGps,
    distanceM: rules.gpsMode == GpsMode.off ? null : distance,
  );
}
