// Author::ImaadUllahKhanYameen
// The four QR payloads. Field names are short to keep the QR small.
// Field order here is the order written into the QR (see docs/04_qr_protocol.md).
import 'dart:convert';
import 'dart:math';

import '../geo/geo.dart';
import '../time/pk_time.dart';

const qrVersion = 1;

final _opId = RegExp(r'^[A-Z0-9-]{1,16}$');
final _plate = RegExp(r'^[A-Z0-9-]{2,16}$');
final _siteCode = RegExp(r'^[A-Z]{2,6}$');
final _nonce = RegExp(r'^[0-9a-f]{16}$');
final _ticketNo = RegExp(r'^[A-Z]{2,6}-\d{2,4}$');

/// 16 hex characters (64 bits) from a secure random source.
String newNonce([Random? random]) {
  final r = random ?? Random.secure();
  return List.generate(8, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
}

String? _str(Map<String, Object?> f, String k, RegExp re) {
  final v = f[k];
  return v is String && re.hasMatch(v) ? v : null;
}

String? _name(Map<String, Object?> f, String k) {
  final v = f[k];
  return v is String && v.trim().isNotEmpty && v.length <= 40 ? v : null;
}

List<int>? _key(Map<String, Object?> f, String k) {
  final v = f[k];
  if (v is! String) return null;
  try {
    final b = base64Decode(v);
    return b.length == 32 ? b : null;
  } on FormatException {
    return null;
  }
}

double? _num(Map<String, Object?> f, String k) {
  final v = f[k];
  return v is num ? v.toDouble() : null;
}

bool _header(Map<String, Object?> f, String type) => f['v'] == qrVersion && f['t'] == type;

/// Operator -> engineer, once. Self-signed with the operator's own key.
class RegQr {
  const RegQr({required this.opId, required this.name, required this.plate, required this.publicKey});

  final String opId;
  final String name;
  final String plate;
  final List<int> publicKey;

  Map<String, Object?> toFields() => {
        'v': qrVersion,
        't': 'reg',
        'op': opId,
        'nm': name,
        'pl': plate,
        'pk': base64Encode(publicKey),
      };

  static RegQr? fromFields(Map<String, Object?> f) {
    if (!_header(f, 'reg')) return null;
    final op = _str(f, 'op', _opId), nm = _name(f, 'nm'), pl = _str(f, 'pl', _plate), pk = _key(f, 'pk');
    if (op == null || nm == null || pl == null || pk == null) return null;
    return RegQr(opId: op, name: nm, plate: pl, publicKey: pk);
  }
}

/// Engineer -> operator, once per operator. Signed by the site (engineer) key.
class SiteQr {
  const SiteQr({
    required this.siteCode,
    required this.siteName,
    required this.publicKey,
    this.lat,
    this.lng,
    this.radiusM,
    this.gpsMode,
    this.validMinutes,
  });

  final String? gpsMode; // 'r' record only, 'e' enforce; absent when GPS is off
  final int? validMinutes; // how long a trip QR stays valid, when not 5
  final String siteCode;
  final String siteName;
  final List<int> publicKey;
  final double? lat;
  final double? lng;
  final int? radiusM;

  Map<String, Object?> toFields() => {
        'v': qrVersion,
        't': 'site',
        'sc': siteCode,
        'nm': siteName,
        if (lat != null && lng != null) ...{'lat': round5(lat!), 'lng': round5(lng!), 'r': radiusM ?? 150},
        'g': ?gpsMode,
        'qv': ?validMinutes,
        'pk': base64Encode(publicKey),
      };

  static SiteQr? fromFields(Map<String, Object?> f) {
    if (!_header(f, 'site')) return null;
    final sc = _str(f, 'sc', _siteCode), nm = _name(f, 'nm'), pk = _key(f, 'pk');
    if (sc == null || nm == null || pk == null) return null;
    final r = f['r'], g = f['g'], qv = f['qv'];
    return SiteQr(
      gpsMode: g == 'r' || g == 'e' ? g! as String : null,
      validMinutes: qv is int && qv >= 1 && qv <= 60 ? qv : null,
      siteCode: sc,
      siteName: nm,
      publicKey: pk,
      lat: _num(f, 'lat'),
      lng: _num(f, 'lng'),
      radiusM: r is int ? r : null,
    );
  }
}

/// Operator -> engineer, every trip. Signed by the operator key.
class TripQr {
  const TripQr({
    required this.siteCode,
    required this.opId,
    required this.plate,
    required this.generatedAt,
    required this.nonce,
    this.gps,
  });

  final String siteCode;
  final String opId;
  final String plate;
  final DateTime generatedAt; // UTC
  final String nonce;
  final GeoFix? gps; // only when the site's GPS mode is not Off

  Map<String, Object?> toFields() => {
        'v': qrVersion,
        't': 'trip',
        'sc': siteCode,
        'op': opId,
        'pl': plate,
        'ts': formatPkIso(generatedAt),
        if (gps != null) ...{
          'lat': round5(gps!.lat),
          'lng': round5(gps!.lng),
          'acc': gps!.accuracyM.round(),
          'mock': gps!.mocked,
        },
        'n': nonce,
      };

  static TripQr? fromFields(Map<String, Object?> f) {
    if (!_header(f, 'trip')) return null;
    final sc = _str(f, 'sc', _siteCode), op = _str(f, 'op', _opId), pl = _str(f, 'pl', _plate);
    final ts = parsePkIso(f['ts']), n = _str(f, 'n', _nonce);
    if (sc == null || op == null || pl == null || ts == null || n == null) return null;
    GeoFix? gps;
    final lat = _num(f, 'lat'), lng = _num(f, 'lng'), acc = _num(f, 'acc');
    if (lat != null || lng != null) {
      if (lat == null || lng == null || acc == null || f['mock'] is! bool) return null;
      gps = GeoFix(lat: lat, lng: lng, accuracyM: acc, mocked: f['mock']! as bool);
    }
    return TripQr(siteCode: sc, opId: op, plate: pl, generatedAt: ts, nonce: n, gps: gps);
  }
}

/// Engineer -> operator, after each ticket. Signed by the site key.
/// Carries the trip's nonce so the operator app can match it to the right trip.
class ReceiptQr {
  const ReceiptQr({
    required this.siteCode,
    required this.ticketNo,
    required this.opId,
    required this.plate,
    required this.exitAt,
    required this.nonce,
    this.distanceM,
  });

  final String siteCode;
  final String ticketNo;
  final String opId;
  final String plate;
  final DateTime exitAt; // UTC, engineer phone time = official exit time
  final String nonce; // the trip QR's "n"
  final int? distanceM;

  Map<String, Object?> toFields() => {
        'v': qrVersion,
        't': 'rcpt',
        'sc': siteCode,
        'tk': ticketNo,
        'op': opId,
        'pl': plate,
        'ex': formatPkIso(exitAt),
        'n': nonce,
        if (distanceM != null) 'd': distanceM,
      };

  static ReceiptQr? fromFields(Map<String, Object?> f) {
    if (!_header(f, 'rcpt')) return null;
    final sc = _str(f, 'sc', _siteCode), tk = _str(f, 'tk', _ticketNo), op = _str(f, 'op', _opId);
    final pl = _str(f, 'pl', _plate), ex = parsePkIso(f['ex']), n = _str(f, 'n', _nonce);
    if (sc == null || tk == null || op == null || pl == null || ex == null || n == null) return null;
    final d = f['d'];
    return ReceiptQr(siteCode: sc, ticketNo: tk, opId: op, plate: pl, exitAt: ex, nonce: n, distanceM: d is int ? d : null);
  }
}
