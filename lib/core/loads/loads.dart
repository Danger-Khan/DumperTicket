// Author::ImaadUllahKhanYameen
// Load and cost, and weighbridge / telemetry files (docs/01_spec.md, "Dormant features").
// Pure Dart, unit-tested.
import 'dart:convert';

import '../time/pk_time.dart';

enum RateType { perTrip, perTonne, perM3 }

const fillLevels = [0.0, 0.5, 0.75, 1.0];

class LoadSettings {
  const LoadSettings({this.capacityM3 = 10, this.densityTpm3 = 1.6, this.rateType = RateType.perTrip, this.rate = 0});
  final double capacityM3;
  final double densityTpm3;
  final RateType rateType;
  final double rate; // PKR
}

class LoadFigures {
  const LoadFigures({required this.m3, required this.tonnes, required this.costPkr});
  final double m3;
  final double tonnes;
  final double costPkr;
}

LoadFigures _priced(double m3, double tonnes, LoadSettings s) => LoadFigures(
      m3: m3,
      tonnes: tonnes,
      costPkr: s.rate *
          switch (s.rateType) {
            RateType.perTrip => 1,
            RateType.perTonne => tonnes,
            RateType.perM3 => m3,
          },
    );

/// Estimate from the fill picture the engineer taps.
LoadFigures estimateLoad(double fill, LoadSettings s) {
  final m3 = s.capacityM3 * fill;
  return _priced(m3, m3 * s.densityTpm3, s);
}

/// From a weighed load in kilograms.
LoadFigures weighedLoad(double kg, LoadSettings s) {
  final tonnes = kg / 1000;
  return _priced(s.densityTpm3 > 0 ? tonnes / s.densityTpm3 : 0, tonnes, s);
}

class Reading {
  const Reading({required this.plate, required this.at, required this.weightKg});
  final String plate;
  final DateTime at; // UTC
  final double weightKg;
}

/// "2026-12-04 12:30" and "2026-12-04T12:30:16" are Pakistan time; an offset or Z is respected.
DateTime? parseReadingTime(String text) {
  var t = text.trim().replaceFirst(' ', 'T');
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}').hasMatch(t)) return null;
  if (!RegExp(r'(Z|[+-]\d{2}:?\d{2})$').hasMatch(t)) t = '$t+05:00';
  return DateTime.tryParse(t)?.toUtc();
}

class ReadingFile {
  const ReadingFile(this.readings, this.skipped);
  final List<Reading> readings;
  final int skipped; // lines that could not be used
}

/// Reads a CSV with the columns plate, time, weight_kg, or a JSON list with the same names.
ReadingFile parseReadings(String content) {
  final text = content.replaceFirst('﻿', '').trim();
  final rows = <List<String>>[];
  if (text.startsWith('[')) {
    final list = jsonDecode(text);
    if (list is! List) throw const FormatException('not a list');
    for (final e in list) {
      rows.add(e is Map ? ['${e['plate'] ?? ''}', '${e['time'] ?? ''}', '${e['weight_kg'] ?? ''}'] : const []);
    }
  } else {
    final lines = const LineSplitter().convert(text).where((l) => l.trim().isNotEmpty).toList();
    if (lines.isEmpty) throw const FormatException('empty file');
    List<String> cells(String l) => l.split(',').map((c) => c.trim().replaceAll('"', '')).toList();
    final head = cells(lines.first).map((c) => c.toLowerCase()).toList();
    final p = head.indexOf('plate'), t = head.indexOf('time'), w = head.indexOf('weight_kg');
    if (p < 0 || t < 0 || w < 0) throw const FormatException('needs the columns plate, time, weight_kg');
    for (final l in lines.skip(1)) {
      final c = cells(l);
      rows.add(c.length > p && c.length > t && c.length > w ? [c[p], c[t], c[w]] : const []);
    }
  }
  final out = <Reading>[];
  var skipped = 0;
  for (final r in rows) {
    final plate = r.length == 3 ? r[0].trim().toUpperCase() : '';
    final at = r.length == 3 ? parseReadingTime(r[1]) : null;
    final kg = r.length == 3 ? double.tryParse(r[2]) : null;
    if (plate.isEmpty || at == null || kg == null || !kg.isFinite || kg < 0 || kg > 200000) {
      skipped++;
    } else {
      out.add(Reading(plate: plate, at: at, weightKg: kg));
    }
  }
  return ReadingFile(out, skipped);
}

class TicketRef {
  const TicketRef(this.id, this.plate, this.scanAt);
  final int id;
  final String plate;
  final DateTime scanAt;
}

/// Matches each reading to the nearest unused ticket of the same plate within
/// [window]. Returns reading index -> ticket id.
Map<int, int> matchReadings(List<Reading> readings, List<TicketRef> tickets,
    {Duration window = const Duration(minutes: 10), Set<int> used = const {}}) {
  final pairs = <(int, int, int)>[]; // seconds apart, reading, ticket
  for (var i = 0; i < readings.length; i++) {
    for (final t in tickets) {
      if (t.plate != readings[i].plate || used.contains(t.id)) continue;
      final gap = readings[i].at.difference(t.scanAt).abs();
      if (gap <= window) pairs.add((gap.inSeconds, i, t.id));
    }
  }
  pairs.sort((a, b) => a.$1.compareTo(b.$1));
  final result = <int, int>{};
  final taken = <int>{};
  for (final (_, i, id) in pairs) {
    if (!result.containsKey(i) && !taken.contains(id)) {
      result[i] = id;
      taken.add(id);
    }
  }
  return result;
}

String readingDayKey(Reading r) => pkDayKey(r.at);
