// Author::ImaadUllahKhanYameen
// Ticket numbers and the tamper-evident chain over saved tickets.
import 'dart:convert';

import 'package:crypto/crypto.dart';

/// STE-01 … STE-99, then STE-100 and up. [n] starts at 1 each day.
String formatTicketNo(String siteCode, int n) {
  if (n < 1) throw ArgumentError.value(n, 'n', 'starts at 1');
  return '$siteCode-${n.toString().padLeft(2, '0')}';
}

/// Every ticket stores the hash of the ticket before it. Editing or deleting
/// any saved ticket breaks the chain from that point on, which
/// [verifyChain] reports (for audits and after a backup restore).
const genesisHash = '0000000000000000000000000000000000000000000000000000000000000000';

String ticketHash({
  required String prevHash,
  required String dayKey,
  required String ticketNo,
  required String scanAtIso,
  required String rawQr,
}) {
  final text = [prevHash, dayKey, ticketNo, scanAtIso, rawQr].join('\n');
  return sha256.convert(utf8.encode(text)).toString();
}

class ChainedTicket {
  const ChainedTicket({
    required this.dayKey,
    required this.ticketNo,
    required this.scanAtIso,
    required this.rawQr,
    required this.prevHash,
    required this.hash,
  });

  final String dayKey;
  final String ticketNo;
  final String scanAtIso;
  final String rawQr;
  final String prevHash;
  final String hash;
}

/// Returns the index of the first broken ticket, or -1 if the chain is whole.
/// [tickets] must be in saving order.
int verifyChain(List<ChainedTicket> tickets) {
  var prev = genesisHash;
  for (var i = 0; i < tickets.length; i++) {
    final t = tickets[i];
    final expect = ticketHash(
      prevHash: prev,
      dayKey: t.dayKey,
      ticketNo: t.ticketNo,
      scanAtIso: t.scanAtIso,
      rawQr: t.rawQr,
    );
    if (t.prevHash != prev || t.hash != expect) return i;
    prev = t.hash;
  }
  return -1;
}
