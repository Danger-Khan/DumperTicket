// Author::ImaadUllahKhanYameen
// The phone's own Ed25519 signing key. The 32-byte seed lives only in Android's
// secure storage (Keystore-backed), never in the database or a backup file.
import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class KeyStore {
  KeyStore({FlutterSecureStorage? storage}) : _storage = storage ?? const FlutterSecureStorage();

  static const _seedKey = 'ed25519_seed_v1';
  final FlutterSecureStorage _storage;
  final _algo = Ed25519();

  /// Loads the key pair, or null if this phone has no key yet.
  Future<SimpleKeyPair?> load() async {
    final s = await _storage.read(key: _seedKey);
    if (s == null) return null;
    return _algo.newKeyPairFromSeed(base64Decode(s));
  }

  /// Makes a new key pair and saves it, replacing any old one.
  /// Operator app: "register this phone again". Engineer app: first setup.
  Future<SimpleKeyPair> create() async {
    final kp = await _algo.newKeyPair();
    final seed = await kp.extractPrivateKeyBytes();
    await _storage.write(key: _seedKey, value: base64Encode(seed));
    return kp;
  }

  Future<SimpleKeyPair> loadOrCreate() async => await load() ?? await create();

  Future<List<int>> publicKeyBytes(SimpleKeyPair kp) async => (await kp.extractPublicKey()).bytes;
}
