// Author::ImaadUllahKhanYameen
// App PIN. local_auth only offers the phone's own lock and fingerprint, so the
// app keeps its own PIN: a salted PBKDF2 hash, plus a lock-out after wrong tries.
import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

class PinHash {
  const PinHash(this.salt, this.hash);

  final String salt; // base64
  final String hash; // base64

  String encode() => '$salt:$hash';

  static PinHash? decode(String? s) {
    final parts = s?.split(':');
    return parts == null || parts.length != 2 ? null : PinHash(parts[0], parts[1]);
  }
}

final _pbkdf2 = Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: 100000, bits: 256);

bool isValidPin(String pin) => RegExp(r'^\d{4,6}$').hasMatch(pin);

Future<PinHash> hashPin(String pin) async {
  final r = Random.secure();
  final salt = List<int>.generate(16, (_) => r.nextInt(256));
  final key = await _pbkdf2.deriveKeyFromPassword(password: pin, nonce: salt);
  return PinHash(base64Encode(salt), base64Encode(await key.extractBytes()));
}

Future<bool> checkPin(String pin, PinHash stored) async {
  final key = await _pbkdf2.deriveKeyFromPassword(password: pin, nonce: base64Decode(stored.salt));
  final a = await key.extractBytes();
  final b = base64Decode(stored.hash);
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}

/// Wait time after [failures] wrong PINs in a row: none for the first 4,
/// then 30 s, 1 min, 2 min … up to 15 min.
Duration pinLockout(int failures) {
  if (failures < 5) return Duration.zero;
  final s = 30 * (1 << min(failures - 5, 5));
  return Duration(seconds: min(s, 900));
}
