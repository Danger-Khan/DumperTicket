// Author::ImaadUllahKhanYameen
// Phone features: GPS (only while the app is open) and fingerprint.
// Tests replace the two hooks below.
import 'package:geolocator/geolocator.dart';
import 'package:local_auth/local_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../core/geo/geo.dart';
import '../l10n/app_localizations.dart';

Future<GeoFix?> Function()? locationOverride;
Future<bool> Function()? fingerprintOverride;

/// The app's own pop-up, then Android's dialog, then one reading (up to 60 s).
/// Returns null when there is no permission, GPS is off or there is no fix.
/// [spinner] is shown while waiting for the satellite fix.
Future<GeoFix?> readLocation(BuildContext context, {String? spinner}) async {
  if (locationOverride != null) return locationOverride!();
  final l = AppLocalizations.of(context);
  try {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      if (!context.mounted) return null;
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          icon: const Icon(Icons.location_on_outlined, size: 40),
          content: Text(l.locationWhy),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.notNow)),
            TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.go)),
          ],
        ),
      );
      if (ok != true) return null;
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      return null;
    }
    if (permission == LocationPermission.denied) return null;
    if (!await Geolocator.isLocationServiceEnabled()) {
      await Geolocator.openLocationSettings();
      return null;
    }
    Future<Position> read() => Geolocator.getCurrentPosition(
          // Satellite GPS directly: works with no internet or SIM.
          locationSettings: AndroidSettings(
              accuracy: LocationAccuracy.best, forceLocationManager: true, timeLimit: const Duration(seconds: 60)),
        );
    if (spinner != null && !context.mounted) return null;
    final p = spinner == null ? await read() : await waiting(context, spinner, read);
    return GeoFix(lat: p.latitude, lng: p.longitude, accuracyM: p.accuracy, mocked: p.isMocked);
  } catch (_) {
    return null;
  }
}

/// Runs [task] behind a spinner with [label].
Future<T> waiting<T>(BuildContext context, String label, Future<T> Function() task) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
          content: Row(children: [
        const CircularProgressIndicator(),
        const SizedBox(width: 20),
        Expanded(child: Text(label)),
      ])),
    ),
  );
  navigator.push(route);
  try {
    return await task();
  } finally {
    if (route.isActive) navigator.removeRoute(route);
  }
}

Future<bool> fingerprintAvailable() async {
  if (fingerprintOverride != null) return true;
  try {
    final auth = LocalAuthentication();
    return await auth.canCheckBiometrics && (await auth.getAvailableBiometrics()).isNotEmpty;
  } catch (_) {
    return false;
  }
}

Future<bool> checkFingerprint(String reason) async {
  if (fingerprintOverride != null) return fingerprintOverride!();
  try {
    return await LocalAuthentication().authenticate(localizedReason: reason, biometricOnly: true);
  } catch (_) {
    return false; // cancelled or locked out: the PIN still works
  }
}
