// Author::ImaadUllahKhanYameen
// Pakistan time (UTC+05:00, no daylight saving). All QR times use this offset,
// so both phones read them the same way whatever their own time zone setting.

const pkOffset = Duration(hours: 5);

String _two(int n) => n.toString().padLeft(2, '0');

/// 2026-12-02T12:30:16+05:00 (seconds precision).
String formatPkIso(DateTime t) {
  final p = t.toUtc().add(pkOffset);
  return '${p.year}-${_two(p.month)}-${_two(p.day)}T'
      '${_two(p.hour)}:${_two(p.minute)}:${_two(p.second)}+05:00';
}

/// Parses an ISO time with an offset. Returns a UTC DateTime, or null.
/// Only the "+05:00" form written by [formatPkIso] is accepted.
DateTime? parsePkIso(Object? value) {
  if (value is! String) return null;
  if (!RegExp(r'^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d\+05:00$').hasMatch(value)) {
    return null;
  }
  return DateTime.tryParse(value)?.toUtc();
}

/// Day key in Pakistan time, e.g. 2026-12-02. Tickets are grouped by this.
String pkDayKey(DateTime t) {
  final p = t.toUtc().add(pkOffset);
  return '${p.year}-${_two(p.month)}-${_two(p.day)}';
}

/// 02-12-2026, as shown on screens and PDFs.
String pkDateLabel(DateTime t) {
  final p = t.toUtc().add(pkOffset);
  return '${_two(p.day)}-${_two(p.month)}-${p.year}';
}

/// 12:31:02
String pkTimeLabel(DateTime t, {bool seconds = true}) {
  final p = t.toUtc().add(pkOffset);
  final hm = '${_two(p.hour)}:${_two(p.minute)}';
  return seconds ? '$hm:${_two(p.second)}' : hm;
}
