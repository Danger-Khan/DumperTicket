// Author::ImaadUllahKhanYameen
// Record checks ("falsehood analysis"): plain rules that flag records worth a look.
// Nothing is blocked; the engineer decides. Pure Dart, unit-tested.
import '../geo/geo.dart';
import '../time/pk_time.dart';

class TripRecord {
  const TripRecord({required this.ticketNo, required this.opId, required this.scanAt, this.opLat, this.opLng, this.fill, this.weightKg});
  final String ticketNo;
  final String opId;
  final DateTime scanAt; // UTC
  final double? opLat;
  final double? opLng;
  final double? fill; // the fill picture tapped at the scan
  final double? weightKg; // from a weighbridge file
}

class Refusal {
  const Refusal({required this.opId, required this.at, required this.reason});
  final String opId;
  final DateTime at;
  final String reason; // ScanFailure.name
}

class CheckRules {
  const CheckRules({
    this.minCycle = const Duration(minutes: 20),
    this.workStartHour = 6,
    this.workEndHour = 20,
    this.capacityKg = 16000,
    this.siteLat,
    this.siteLng,
    this.siteRadiusM = 150,
  });
  final Duration minCycle;
  final int workStartHour;
  final int workEndHour;
  final double capacityKg;
  final double? siteLat;
  final double? siteLng;
  final double siteRadiusM;
}

enum FlagType {
  shortCycle(25),
  loadMismatch(25),
  manyRejections(20),
  clockGames(15),
  offSite(30),
  oddHours(10);

  const FlagType(this.weight);
  final int weight;
}

class Flag {
  const Flag(this.type, this.opId, this.dayKey, this.reason);
  final FlagType type;
  final String opId;
  final String dayKey;
  final String reason;
}

class OperatorRisk {
  const OperatorRisk(this.opId, this.dayKey, this.score, this.flags);
  final String opId;
  final String dayKey;
  final int score; // 0 to 100
  final List<Flag> flags;
}

List<OperatorRisk> checkRecords(List<TripRecord> trips, List<Refusal> refusals, CheckRules rules) {
  final flags = <Flag>[];
  void add(FlagType type, String op, DateTime at, String reason) => flags.add(Flag(type, op, pkDayKey(at), reason));

  final ordered = [...trips]..sort((a, b) => a.scanAt.compareTo(b.scanAt));
  final last = <String, TripRecord>{};
  for (final t in ordered) {
    final before = last[t.opId];
    if (before != null) {
      final gap = t.scanAt.difference(before.scanAt);
      if (gap < rules.minCycle) {
        add(FlagType.shortCycle, t.opId, t.scanAt, '${t.ticketNo}: only ${gap.inMinutes} min after ${before.ticketNo}');
      }
    }
    last[t.opId] = t;

    final kg = t.weightKg;
    if (kg != null && rules.capacityKg > 0) {
      if (t.fill == 1.0 && kg < rules.capacityKg * 0.5) {
        add(FlagType.loadMismatch, t.opId, t.scanAt, '${t.ticketNo}: marked full but weighed ${(kg / 1000).toStringAsFixed(1)} t');
      } else if (kg > rules.capacityKg) {
        add(FlagType.loadMismatch, t.opId, t.scanAt, '${t.ticketNo}: ${(kg / 1000).toStringAsFixed(1)} t is above capacity');
      }
    }

    final lat = t.opLat, lng = t.opLng, sLat = rules.siteLat, sLng = rules.siteLng;
    if (lat != null && lng != null && sLat != null && sLng != null) {
      final away = distanceM(sLat, sLng, lat, lng);
      if (away > rules.siteRadiusM) add(FlagType.offSite, t.opId, t.scanAt, '${t.ticketNo}: QR made ${away.round()} m from the exit');
    }

    final hour = t.scanAt.toUtc().add(pkOffset).hour;
    if (hour < rules.workStartHour || hour >= rules.workEndHour) {
      add(FlagType.oddHours, t.opId, t.scanAt, '${t.ticketNo}: outside working hours');
    }
  }

  final byDay = <(String, String), List<Refusal>>{};
  for (final r in refusals) {
    byDay.putIfAbsent((r.opId, pkDayKey(r.at)), () => []).add(r);
  }
  for (final entry in byDay.entries) {
    final list = entry.value;
    if (list.length >= 3) add(FlagType.manyRejections, entry.key.$1, list.first.at, '${list.length} refused scans');
    final clock = list.where((r) => r.reason == 'clockAhead' || r.reason == 'tooOld').length;
    if (clock >= 2) add(FlagType.clockGames, entry.key.$1, list.first.at, '$clock refusals for phone time');
    final mocked = list.where((r) => r.reason == 'gpsMocked').length;
    if (mocked > 0) add(FlagType.offSite, entry.key.$1, list.first.at, 'Fake GPS seen $mocked time(s)');
  }

  final grouped = <(String, String), List<Flag>>{};
  for (final f in flags) {
    grouped.putIfAbsent((f.opId, f.dayKey), () => []).add(f);
  }
  final result = [
    for (final e in grouped.entries)
      OperatorRisk(
        e.key.$1,
        e.key.$2,
        // Each kind of problem counts once towards the score.
        e.value.map((f) => f.type).toSet().fold(0, (sum, t) => sum + t.weight).clamp(0, 100),
        e.value,
      )
  ];
  result.sort((a, b) => a.dayKey == b.dayKey ? b.score.compareTo(a.score) : b.dayKey.compareTo(a.dayKey));
  return result;
}
