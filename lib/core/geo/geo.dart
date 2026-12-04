// Author::ImaadUllahKhanYameen
import 'dart:math' as math;

/// One GPS reading.
class GeoFix {
  const GeoFix({
    required this.lat,
    required this.lng,
    required this.accuracyM,
    required this.mocked,
  });

  final double lat;
  final double lng;
  final double accuracyM;
  final bool mocked;
}

/// Distance in metres between two points (haversine).
double distanceM(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371000.0;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLng = rad(lng2 - lng1);
  final a = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLng / 2), 2);
  return 2 * r * math.asin(math.min(1, math.sqrt(a)));
}

/// Coordinates are written with 5 decimals (about 1 m).
double round5(double v) => (v * 100000).roundToDouble() / 100000;
