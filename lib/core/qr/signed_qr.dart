// Author::ImaadUllahKhanYameen
// Signed QR text: how a payload is turned into QR text and back.
//
// Rule (see docs/04_qr_protocol.md):
//   * The QR text is one JSON object. Its LAST field is "sig".
//   * The signed bytes are the UTF-8 bytes of the QR text with the
//     `,"sig":"..."` part removed, i.e. exactly the JSON the signer wrote.
//   * The verifier never re-encodes JSON, so number formatting and key order
//     can't break a valid signature.
import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

final _sigTail = RegExp(r',"sig":"([A-Za-z0-9+/]{86}==)"\}$');

/// A QR text split into its signed body and its signature.
class SignedText {
  SignedText._(this.body, this.signature, this.fields);

  /// The exact JSON text that was signed (without "sig").
  final String body;

  /// 64-byte Ed25519 signature.
  final Uint8List signature;

  /// The decoded fields of [body].
  final Map<String, Object?> fields;

  /// Splits raw QR text. Returns null if it isn't a signed Dumper Ticket QR.
  static SignedText? tryParse(String raw) {
    final text = raw.trim();
    if (text.length > 600) return null; // our QRs stay well under ~300 chars
    final m = _sigTail.firstMatch(text);
    if (m == null) return null;
    final body = '${text.substring(0, m.start)}}';
    final Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, Object?>) return null;
    if (decoded.containsKey('sig')) return null; // "sig" must appear once, last
    final sig = base64Decode(m.group(1)!);
    if (sig.length != 64) return null;
    return SignedText._(body, sig, decoded);
  }

  /// Checks the signature against an Ed25519 public key (32 bytes).
  Future<bool> verify(List<int> publicKey) async {
    if (publicKey.length != 32) return false;
    return Ed25519().verify(
      utf8.encode(body),
      signature: Signature(
        signature,
        publicKey: SimplePublicKey(publicKey, type: KeyPairType.ed25519),
      ),
    );
  }
}

/// Builds signed QR text from ordered fields (insertion order is kept).
Future<String> signFields(Map<String, Object?> fields, SimpleKeyPair key) async {
  if (fields.containsKey('sig')) {
    throw ArgumentError('fields must not contain "sig"');
  }
  final body = jsonEncode(fields);
  final sig = await Ed25519().sign(utf8.encode(body), keyPair: key);
  return '${body.substring(0, body.length - 1)},"sig":"${base64Encode(sig.bytes)}"}';
}
