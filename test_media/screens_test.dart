// Author::ImaadUllahKhanYameen
// Renders the real app screens to PNGs for the walkthrough video (not part of the test suite).
// Run: flutter test --update-goldens test_media/screens_test.dart
import 'dart:io';

import 'package:drift/native.dart';
import 'package:dumper_ticket/core/crypto/key_store.dart';
import 'package:dumper_ticket/core/time/pk_time.dart';
import 'package:dumper_ticket/engineer/admin_tab.dart';
import 'package:dumper_ticket/engineer/data/engineer_db.dart';
import 'package:dumper_ticket/engineer/engineer_app.dart';
import 'package:dumper_ticket/engineer/ticket_service.dart';
import 'package:dumper_ticket/operator/data/operator_db.dart';
import 'package:dumper_ticket/operator/operator_app.dart';
import 'package:dumper_ticket/operator/operator_service.dart';
import 'package:dumper_ticket/shared/reports.dart';
import 'package:dumper_ticket/shared/ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> font(String family, List<String> files) async {
  final l = FontLoader(family);
  for (final f in files) {
    l.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await l.load();
}

void main() {
  testWidgets('walkthrough screens', (tester) async {
    debugDisableShadows = false;
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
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

    // Runs a database / crypto future while pumping, so nothing waits on a frozen test clock.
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

    Future<void> open(Widget app) async {
      await tester.pumpWidget(const SizedBox());
      await settle(4);
      await tester.pumpWidget(KeyedSubtree(key: UniqueKey(), child: app));
      await settle();
    }

    Future<void> shot(String name) async {
      // ignore: avoid_print
      print('shot $name');
      await settle(4);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/$name.png'));
    }

    Future<void> tap(Finder x) async {
      await tester.ensureVisible(x.first);
      await tester.tap(x.first);
      await settle();
    }

    Future<void> type(int field, String text) => tester.enterText(find.byType(TextField).at(field), text);

    final op = OperatorService(OperatorDb(NativeDatabase.memory()));
    final eng = TicketService(EngineerDb(NativeDatabase.memory()));
    const opStore = FlutterSecureStorage();

    // ---- Engineer: set up the site ----
    await open(EngineerApp(service: eng));
    await type(0, 'Ring Road, Peshawar');
    await type(2, '1234');
    await shot('e_setup');
    await tap(find.text('Save'));
    await settle(30);
    await shot('e_home_empty');
    final engSeed = (await run(() => opStore.readAll()))!;

    // ---- Operator: set up ----
    FlutterSecureStorage.setMockInitialValues({});
    await open(OperatorApp(service: op));
    await type(0, 'OP-014');
    await type(1, 'Gul Khan');
    await type(2, 'LES-4521');
    await type(3, '2580');
    await shot('o_setup');
    await tap(find.byIcon(Icons.check));
    await settle(40);
    await shot('o_register');
    final opSeed = (await run(() => opStore.readAll()))!;
    final opKey = (await run(() => KeyStore().load()))!;
    final regQr = (await run(() async => op.registrationQr((await op.db.profile())!, opKey)))!;

    // ---- Engineer: register the operator ----
    FlutterSecureStorage.setMockInitialValues(engSeed);
    final engKey = (await run(() => KeyStore().load()))!;
    await open(EngineerApp(service: eng));
    await tap(find.byIcon(Icons.people_outline));
    await shot('e_operators_empty');
    scanOverride = (_) async => regQr;
    await tap(find.text('Register operator'));
    await type(0, '1234');
    await shot('e_pin');
    await tap(find.byIcon(Icons.lock_open));
    await settle(30);
    await shot('e_approve');
    await tap(find.text('Approve'));
    await shot('e_siteqr');
    final siteQr = (await run(() async => eng.siteQr((await eng.site())!, engKey)))!;
    await run(() => op.joinSite(siteQr));
    await tap(find.byType(BackButton));
    await shot('e_operators');

    // two earlier trips, so "today" has history
    for (final back in [3, 2]) {
      await run(() async {
        final at = DateTime.now().subtract(Duration(minutes: back * 4));
        final t = await op.makeTrip((await op.db.profile())!, opKey, now: at);
        final r = await eng.record(t.qr, now: at.add(const Duration(seconds: 20)));
        await op.acceptReceipt(await eng.receiptQr(r.ticket!, engKey), now: at.add(const Duration(seconds: 30)));
      });
    }

    // ---- Operator: a trip ----
    FlutterSecureStorage.setMockInitialValues(opSeed);
    await open(OperatorApp(service: op));
    await type(0, '2580');
    await shot('o_pin');
    await tap(find.byIcon(Icons.lock_open));
    await settle(30);
    await shot('o_home');
    await tap(find.byIcon(Icons.qr_code_2));
    await shot('o_tripqr');
    final last = (await run(() => op.db.select(op.db.myTrips).get()))!.last;
    // the QR text on screen, rebuilt for the engineer side
    final trip = (await run(() async => op.makeTrip((await op.db.profile())!, opKey)))!;
    expect(last.ticketNo, isNull);
    final outcome = (await run(() => eng.record(trip.qr)))!;
    final receipt = (await run(() => eng.receiptQr(outcome.ticket!, engKey)))!;
    scanOverride = (_) async => receipt;
    await tap(find.byIcon(Icons.qr_code_scanner));
    await settle(30);
    await tester.pump(const Duration(seconds: 6));
    await shot('o_home_after');
    await tap(find.byIcon(Icons.receipt_long_outlined));
    await shot('o_trips');
    await tap(find.byIcon(Icons.settings_outlined));
    await tap(find.text('اردو'));
    await tap(find.byIcon(Icons.home_outlined));
    await shot('o_home_urdu');

    // ---- Engineer: scan, ticket, refusal, reports, admin, theme ----
    FlutterSecureStorage.setMockInitialValues(engSeed);
    await open(EngineerApp(service: eng));
    await shot('e_home');
    final fresh = (await run(() async => op.makeTrip((await op.db.profile())!, opKey)))!;
    scanOverride = (_) async => fresh.qr;
    await tap(find.byIcon(Icons.qr_code_scanner));
    await settle(30);
    await shot('e_saved');
    await tap(find.text('Scan next dumper')); // same QR again: refused
    await settle(30);
    await shot('e_rejected');
    await tap(find.text('Back to home'));
    await tap(find.byIcon(Icons.description_outlined));
    await shot('e_reports');
    await tap(find.byIcon(Icons.admin_panel_settings_outlined));
    await settle(30);
    await shot('e_admin_top');
    final adminList = find.descendant(of: find.byType(AdminTab), matching: find.byType(Scrollable)).first;
    Future<void> reveal(Finder f) async {
      await tester.scrollUntilVisible(f, 250, scrollable: adminList);
      await settle(10);
    }

    // Feature lab: switching one on asks for the PIN and shows its settings.
    await reveal(find.text('Load and cost'));
    await tap(find.text('Load and cost'));
    await type(0, '1234');
    await tap(find.byIcon(Icons.lock_open));
    await settle(40);
    await reveal(find.text('Dumper capacity (m³)'));
    await shot('e_featurelab');
    expect((await run(() => eng.db.select(eng.db.adminLog).get()))!.map((l) => l.setting), contains('load_cost'));
    await tester.scrollUntilVisible(find.byIcon(Icons.verified_outlined), -250, scrollable: adminList);
    await settle(10);
    await tap(find.byIcon(Icons.verified_outlined));
    await shot('e_admin');
    await tester.pump(const Duration(seconds: 6));
    await tap(find.byIcon(Icons.settings_outlined));
    await tap(find.text('Daylight'));
    await shot('e_daylight');

    // The driver accepts the receipt for the ticket just saved, so both phones match.
    await run(() async {
      final t = (await eng.ticketsFor(pkDayKey(DateTime.now()))).last;
      await op.acceptReceipt(await eng.receiptQr(t, engKey));
    });
    await run(() => op.db.delete(op.db.settings).go()); // back to English
    FlutterSecureStorage.setMockInitialValues(opSeed);
    await open(OperatorApp(service: op));
    await type(0, '2580');
    await tap(find.byIcon(Icons.lock_open));
    await settle(30);
    await shot('o_home_after');
    await tap(find.byIcon(Icons.receipt_long_outlined));
    await shot('o_trips');
    await tap(find.byIcon(Icons.settings_outlined));
    await tap(find.text('اردو'));
    await tap(find.byIcon(Icons.home_outlined));
    await shot('o_home_urdu');

    await run(() async {
      final list = await eng.ticketsFor(pkDayKey(DateTime.now()));
      final bytes = await buildPdfReport(
        title: 'Ring Road, Peshawar: daily report',
        subtitle: pkDayKey(DateTime.now()),
        summary: ['Total trips: ${list.length}', 'LES-4521: ${list.length}'],
        headers: ['Date', 'Ticket', 'Operator', 'Plate', 'QR made', 'Exit'],
        rows: [for (final t in list) [pkDateLabel(t.scanAt), t.ticketNo, t.opId, t.plate, pkTimeLabel(t.qrAt), pkTimeLabel(t.scanAt)]],
      );
      File('test_media/shots/daily.pdf').writeAsBytesSync(bytes);
    });

    scanOverride = null;
    debugDisableShadows = true;
    await tester.pumpWidget(const SizedBox());
    await settle(6);
    await tester.pump(const Duration(seconds: 30));
  }, timeout: const Timeout(Duration(minutes: 7)));
}
