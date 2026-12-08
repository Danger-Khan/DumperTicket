// Author::ImaadUllahKhanYameen
// Renders the real Site Engineer screens at Play Store device sizes (not part of the test suite).
// Run: flutter test --update-goldens test_media/store_shots_test.dart
// Names and plates are made-up sample data.
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:drift/native.dart';
import 'package:dumper_ticket/core/crypto/key_store.dart';
import 'package:dumper_ticket/engineer/data/engineer_db.dart';
import 'package:dumper_ticket/engineer/engineer_app.dart';
import 'package:dumper_ticket/engineer/ticket_service.dart';
import 'package:dumper_ticket/operator/data/operator_db.dart';
import 'package:dumper_ticket/operator/operator_service.dart';
import 'package:dumper_ticket/shared/ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// folder: (pixels, pixels per logical point)
const devices = <String, (Size, double)>{
  'phone': (Size(1080, 1920), 3),
  'tablet7': (Size(1080, 1920), 1.875),
  'tablet10': (Size(2560, 1440), 2),
  'chromebook': (Size(1920, 1080), 1.25),
  'foldable': (Size(2208, 1656), 2.625),
};

const drivers = [('OP-014', 'Gul Khan', 'LES-4521'), ('OP-022', 'Noor Ali', 'PES-1180'), ('OP-031', 'Sher Zaman', 'KPK-7734')];

Future<void> font(String family, List<String> files) async {
  final l = FontLoader(family);
  for (final f in files) {
    l.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await l.load();
}

void main() {
  for (final device in devices.entries) {
    testWidgets('store screens: ${device.key}', (tester) async {
      debugDisableShadows = false;
      tester.view.physicalSize = device.value.$1;
      tester.view.devicePixelRatio = device.value.$2;
      addTearDown(tester.view.reset);
      FlutterSecureStorage.setMockInitialValues({});
      const f = 'assets/fonts';
      final sdk = Platform.environment['FLUTTER_ROOT']!;
      await tester.runAsync(() async {
        await font('Inter', ['$f/Inter-Regular.ttf', '$f/Inter-Medium.ttf', '$f/Inter-SemiBold.ttf', '$f/Inter-Bold.ttf']);
        await font('NotoNaskhArabic', ['$f/NotoNaskhArabic-Regular.ttf', '$f/NotoNaskhArabic-Bold.ttf']);
        await font('MaterialIcons', ['$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf']);
      });

      Future<void> settle([int n = 14]) async {
        for (var i = 0; i < n; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
          await tester.pump(const Duration(milliseconds: 120));
        }
      }

      Future<T> run<T>(Future<T> Function() job) async {
        late T value;
        Object? error;
        var done = false;
        job().then((v) { value = v; done = true; }, onError: (Object e) { error = e; done = true; });
        for (var i = 0; i < 400 && !done; i++) {
          await settle(1);
        }
        if (!done) throw StateError('job did not finish');
        if (error != null) throw error!;
        return value;
      }

      var number = 0;
      Future<void> shot(String name) async {
        await tester.pump(const Duration(seconds: 6)); // let messages disappear
        await settle(6);
        number++;
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../store/graphics/screens/engineer_${device.key}/${'$number'.padLeft(2, '0')}_$name.png'));
      }

      Future<void> tap(Finder x) async {
        await tester.ensureVisible(x.first);
        await tester.tap(x.first);
        await settle();
      }

      final eng = TicketService(EngineerDb(NativeDatabase.memory()));

      await tester.pumpWidget(EngineerApp(service: eng));
      await settle();
      await tester.enterText(find.byType(TextField).at(0), 'Ring Road, Peshawar');
      await tester.enterText(find.byType(TextField).at(2), '1234');
      await tap(find.text('Save'));
      await settle(30);
      final engKey = (await run(() => KeyStore().load()))!;

      // Three sample operators with a few trips each.
      final ops = <(OperatorService, SimpleKeyPair)>[];
      for (final (id, name, plate) in drivers) {
        await run(() async {
          final op = OperatorService(OperatorDb(NativeDatabase.memory()));
          final key = await Ed25519().newKeyPair();
          await op.saveProfile(opId: id, name: name, plate: plate, pin: '2580', publicKey: (await key.extractPublicKey()).bytes);
          final qr = await op.registrationQr((await op.db.profile())!, key);
          await eng.saveOperator((await eng.readRegistration(qr))!);
          await op.joinSite(await eng.siteQr((await eng.site())!, engKey));
          ops.add((op, key));
        });
      }
      var minutesAgo = 150;
      for (var round = 0; round < 3; round++) {
        for (final (op, key) in ops) {
          await run(() async {
            final at = DateTime.now().subtract(Duration(minutes: minutesAgo));
            final trip = await op.makeTrip((await op.db.profile())!, key, now: at);
            await eng.record(trip.qr, now: at.add(const Duration(seconds: 20)));
          });
          minutesAgo -= 16;
        }
      }

      await tester.pumpWidget(KeyedSubtree(key: UniqueKey(), child: EngineerApp(service: eng)));
      await settle(30);
      await shot('home');

      final fresh = (await run(() async => ops.first.$1.makeTrip((await ops.first.$1.db.profile())!, ops.first.$2)))!;
      scanOverride = (_) async => fresh.qr;
      await tap(find.byIcon(Icons.qr_code_scanner));
      await settle(30);
      await shot('ticket_saved');
      await tap(find.text('Scan next dumper')); // the same QR again is refused
      await settle(30);
      await shot('refused');
      await tap(find.text('Back to home'));
      await tap(find.byIcon(Icons.people_outline));
      await shot('operators');
      await tap(find.byIcon(Icons.description_outlined));
      await shot('reports');
      await tap(find.byIcon(Icons.admin_panel_settings_outlined));
      await settle(30);
      await shot('admin');

      scanOverride = null;
      debugDisableShadows = true;
      await tester.pumpWidget(const SizedBox());
      await settle(6);
      await tester.pump(const Duration(seconds: 30));
      await run(() async {
        await eng.db.close();
        for (final (op, _) in ops) {
          await op.db.close();
        }
      });
    }, timeout: const Timeout(Duration(minutes: 7)));
  }
}
