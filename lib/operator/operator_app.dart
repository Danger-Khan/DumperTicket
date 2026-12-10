// Author::ImaadUllahKhanYameen
// Operator app: one fixed Night blue look, large text, Pashto / Urdu / English.
import 'dart:async';

import 'package:cryptography/cryptography.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../core/crypto/key_store.dart';
import '../core/geo/geo.dart';
import '../core/crypto/pin.dart';
import '../core/theme/app_theme.dart';
import '../core/time/pk_time.dart';
import '../l10n/app_localizations.dart';
import '../shared/device.dart';
import '../shared/home_widget.dart';
import '../shared/reports.dart';
import '../shared/tab_shell.dart';
import '../shared/ui.dart';
import 'data/operator_db.dart';
import 'operator_service.dart';

const _languages = {'ps': 'پښتو', 'ur': 'اردو', 'en': 'English'};

class OperatorApp extends StatefulWidget {
  const OperatorApp({super.key, this.service});
  final OperatorService? service; // tests pass an in-memory one

  @override
  State<OperatorApp> createState() => _OperatorAppState();
}

class _OperatorAppState extends State<OperatorApp> {
  late final service = widget.service ?? OperatorService(OperatorDb());
  final keys = KeyStore();
  var _locale = const Locale('en');
  MyProfileData? _profile;
  SimpleKeyPair? _key;
  var _loading = true;
  var _unlocked = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = service.db;
    final lang = await (db.select(db.settings)..where((s) => s.key.equals('lang'))).getSingleOrNull();
    final p = await db.profile();
    final k = await keys.load();
    fingerprintOn = await service.setting('fingerprint') == '1';
    if (!mounted) return;
    setState(() {
      if (lang != null) _locale = Locale(lang.value);
      _profile = p;
      _key = k;
      _loading = false;
    });
  }

  Future<void> _setLanguage(String code) async {
    setState(() => _locale = Locale(code));
    await service.db
        .into(service.db.settings)
        .insertOnConflictUpdate(SettingsCompanion(key: const Value('lang'), value: Value(code)));
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        // A new key when the stage changes closes any pushed pages and dialogs.
        key: ValueKey('${_profile?.siteCode}-$_unlocked'),
        onGenerateTitle: (c) => AppLocalizations.of(c).operatorAppName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(AppSkin.nightBlue, large: true),
        locale: _locale,
        supportedLocales: const [Locale('ps'), Locale('ur'), Locale('en')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Builder(builder: _home),
      );

  Widget _home(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = _profile, k = _key;
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (p == null || k == null) {
      return _Setup(
        locale: _locale.languageCode,
        onLanguage: _setLanguage,
        onSave: (id, name, plate, pin) async {
          final key = await keys.create();
          await service.saveProfile(opId: id, name: name, plate: plate, pin: pin, publicKey: await keys.publicKeyBytes(key));
          _unlocked = true;
          await _load();
        },
      );
    }
    final pin = PinHash.decode(p.pinHash);
    if (!_unlocked && pin != null) {
      return Scaffold(
        body: PageBody(children: [const SizedBox(height: 60), PinForm(stored: pin, onOk: () => setState(() => _unlocked = true))]),
      );
    }
    if (p.siteCode == null) return _Register(service: service, profile: p, keyPair: k, onDone: _load);
    return TabShell(tabs: [
      TabSpec(icon: Icons.home_outlined, label: l.tabHome, page: _HomeTab(service: service, profile: p, keyPair: k, onChanged: _load)),
      TabSpec(icon: Icons.receipt_long_outlined, label: l.tabMyTrips, page: _TripsTab(service: service, profile: p)),
      TabSpec(
        icon: Icons.settings_outlined,
        label: l.tabSettings,
        page: Builder(
          builder: (context) => PageBody(children: [
            Text('${p.name}\n${p.opId} · ${p.plate}\n${p.siteName}', style: Theme.of(context).textTheme.titleMedium),
            gap,
            _LanguagePicker(value: _locale.languageCode, onChanged: _setLanguage),
            gap,
            if (pin != null)
              SecuritySettings(
                stored: pin,
                onNewPin: (v) async {
                  await service.changePin(v);
                  await _load();
                },
                onFingerprint: (on) => service.put('fingerprint', on ? '1' : '0'),
              ),
            gap,
            HomeWidgetButton(label: l.addWidget, help: l.widgetHelp),
            gap,
            const PrivacyButton.operator(),
            gap,
            OutlinedButton.icon(
              icon: const Icon(Icons.qr_code),
              label: Text(l.registerAgain),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => _Register(service: service, profile: p, keyPair: k, onDone: () async {
                      await _load();
                      if (c.mounted) Navigator.pop(c);
                    })),
              ),
            ),
          ]),
        ),
      ),
    ]);
  }
}

class _LanguagePicker extends StatelessWidget {
  const _LanguagePicker({required this.value, required this.onChanged});
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, children: [
        for (final e in _languages.entries)
          ChoiceChip(label: Text(e.value), selected: value == e.key, onSelected: (_) => onChanged(e.key)),
      ]);
}

class _Setup extends StatefulWidget {
  const _Setup({required this.locale, required this.onLanguage, required this.onSave});
  final String locale;
  final ValueChanged<String> onLanguage;
  final Future<void> Function(String id, String name, String plate, String pin) onSave;

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  final _id = TextEditingController(), _name = TextEditingController();
  final _plate = TextEditingController(), _pin = TextEditingController();
  var _busy = false;

  Future<void> _save() async {
    final id = _id.text.trim().toUpperCase(), name = _name.text.trim(), plate = _plate.text.trim().toUpperCase();
    final okId = RegExp(r'^[A-Z0-9-]{1,16}$').hasMatch(id), okPlate = RegExp(r'^[A-Z0-9-]{2,16}$').hasMatch(plate);
    if (!okId || !okPlate || name.isEmpty || !isValidPin(_pin.text)) {
      final l = AppLocalizations.of(context);
      toast(context, '${l.opId} · ${l.name} · ${l.plate} (A-Z 0-9 -) · ${l.pin}');
      return;
    }
    setState(() => _busy = true);
    await widget.onSave(id, name, plate, _pin.text);
  }

  InputDecoration _field(String label, IconData icon, [String? hint]) =>
      InputDecoration(labelText: label, hintText: hint, prefixIcon: Icon(icon));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: PageBody(children: [
        Text(l.setup, style: Theme.of(context).textTheme.headlineMedium),
        gap,
        _LanguagePicker(value: widget.locale, onChanged: widget.onLanguage),
        gap,
        TextField(controller: _id, decoration: _field(l.opId, Icons.badge_outlined, 'OP-014')),
        gap,
        TextField(controller: _name, maxLength: 40, decoration: _field(l.name, Icons.person_outline)),
        TextField(controller: _plate, decoration: _field(l.plate, Icons.local_shipping_outlined, 'LES-4521')),
        gap,
        TextField(
            controller: _pin,
            obscureText: true,
            maxLength: 6,
            keyboardType: TextInputType.number,
            decoration: _field(l.pin, Icons.lock_outline)),
        gap,
        FilledButton.icon(onPressed: _busy ? null : _save, icon: const Icon(Icons.check), label: Text(l.save)),
      ]),
    );
  }
}

class _Register extends StatefulWidget {
  const _Register({required this.service, required this.profile, required this.keyPair, required this.onDone});
  final OperatorService service;
  final MyProfileData profile;
  final SimpleKeyPair keyPair;
  final Future<void> Function() onDone;

  @override
  State<_Register> createState() => _RegisterState();
}

class _RegisterState extends State<_Register> {
  late final Future<String> _qr = widget.service.registrationQr(widget.profile, widget.keyPair);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('${widget.profile.name} · ${widget.profile.plate}')),
      body: PageBody(children: [
        Text(l.showToEngineer, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
        gap,
        FutureBuilder(future: _qr, builder: (c, s) => s.hasData ? QrCard(s.data!) : const SizedBox(height: 200)),
        gap,
        FilledButton.icon(
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(l.scanSite),
          onPressed: () async {
            final raw = await scanQr(context, l.scanSite);
            if (raw == null) return;
            if (await widget.service.joinSite(raw)) {
              await widget.onDone();
            } else if (context.mounted) {
              toast(context, l.notThisQr);
            }
          },
        ),
      ]),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.service, required this.profile, required this.keyPair, required this.onChanged});
  final OperatorService service;
  final MyProfileData profile;
  final SimpleKeyPair keyPair;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final db = service.db;
    return StreamBuilder(
      stream: db.select(db.myTrips).watch(),
      builder: (context, snap) {
        final today = pkDayKey(DateTime.now());
        final trips = (snap.data ?? <MyTrip>[])
            .where((t) => t.ticketNo != null && pkDayKey(t.exitAt!) == today)
            .toList()
            .reversed
            .toList();
        if (snap.hasData) updateHomeWidget(trips.length, (n) => '${l.today}: $n', context.skin);
        return PageBody(children: [
          Text(profile.name, style: Theme.of(context).textTheme.titleLarge),
          Text(profile.plate, style: Theme.of(context).textTheme.bodySmall),
          _SiteSign(key: ValueKey('${profile.siteLat}-${profile.siteLng}'), service: service),
          gap,
          SizedBox(
            height: 180,
            child: FilledButton(
              onPressed: () async {
                final mode = await service.gpsMode();
                GeoFix? fix;
                if (mode.isNotEmpty) {
                  if (!context.mounted) return;
                  fix = await readLocationShown(context);
                  if (!context.mounted) return;
                  // Enforce: no good position, no QR. Record only: carry on without it.
                  if (mode == 'e' && (fix == null || fix.mocked)) {
                    toast(context, fix == null ? l.openSky : l.fakeGps);
                    return;
                  }
                }
                final trip = await service.makeTrip((await db.profile())!, keyPair, gps: fix);
                final minutes = await service.validMinutes();
                if (!context.mounted) return;
                await Navigator.push(context, MaterialPageRoute(builder: (_) => _TripPage(service: service, trip: trip, minutes: minutes)));
                await onChanged();
              },
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.qr_code_2, size: 72),
                Text(l.tripQr, style: const TextStyle(fontSize: 28)),
              ]),
            ),
          ),
          gap,
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_shipping_outlined),
              title: Text(l.today),
              trailing: Text('${trips.length}', style: Theme.of(context).textTheme.headlineMedium),
            ),
          ),
          for (final t in trips)
            Card(
              child: ListTile(
                title: Text(t.ticketNo!, textDirection: TextDirection.ltr),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(pkTimeLabel(t.exitAt!, seconds: false), style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(width: 8),
                  Icon(Icons.check, color: context.skin.success),
                ]),
              ),
            ),
        ]);
      },
    );
  }
}

class _TripPage extends StatefulWidget {
  const _TripPage({required this.service, required this.trip, required this.minutes});
  final OperatorService service;
  final TripMade trip;
  final int minutes;

  @override
  State<_TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<_TripPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final left = Duration(minutes: widget.minutes) - DateTime.now().difference(widget.trip.madeAt);
    final alive = left > Duration.zero;
    return Scaffold(
      appBar: AppBar(title: Text(l.tripQr)),
      body: PageBody(children: [
        Text(alive ? l.showAtExit : l.expired, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
        gap,
        if (alive) ...[
          QrCard(widget.trip.qr),
          gap,
          Text('${l.validFor} ${left.inMinutes}:${(left.inSeconds % 60).toString().padLeft(2, '0')}', textAlign: TextAlign.center),
          LinearProgressIndicator(value: left.inSeconds / (widget.minutes * 60)),
          gap,
        ],
        OutlinedButton.icon(
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(l.scanReceipt),
          onPressed: () async {
            final raw = await scanQr(context, l.scanReceipt);
            if (raw == null) return;
            final r = await widget.service.acceptReceipt(raw);
            if (!context.mounted) return;
            if (r == null) {
              toast(context, l.notThisQr);
            } else {
              toast(context, '${l.recorded}: ${r.ticketNo}');
              Navigator.pop(context);
            }
          },
        ),
      ]),
    );
  }
}

class _TripsTab extends StatelessWidget {
  const _TripsTab({required this.service, required this.profile});
  final OperatorService service;
  final MyProfileData profile;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return StreamBuilder(
      stream: service.db.select(service.db.myTrips).watch(),
      builder: (context, snap) {
        final trips = (snap.data ?? <MyTrip>[]).reversed.toList();
        return PageBody(children: [
          FilledButton.icon(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(l.pdfAll),
            onPressed: trips.isEmpty
                ? null
                : () => sharePdfReport(
                      title: 'My trips',
                      subtitle: '${profile.opId} · ${profile.plate}',
                      fileName: 'my_trips_${profile.opId}.pdf',
                      summary: ['Trips with a ticket: ${trips.where((t) => t.ticketNo != null).length}'],
                      headers: ['Date', 'QR made', 'Ticket', 'Exit time'],
                      rows: [
                        for (final t in trips.reversed)
                          [
                            pkDateLabel(t.qrAt),
                            pkTimeLabel(t.qrAt),
                            t.ticketNo ?? 'No receipt',
                            t.exitAt == null ? '-' : pkTimeLabel(t.exitAt!)
                          ]
                      ],
                    ),
          ),
          gap,
          for (final t in trips)
            Card(
              child: ListTile(
                title: Text(t.ticketNo ?? l.noReceipt),
                subtitle: Text('${pkDateLabel(t.qrAt)}  ${pkTimeLabel(t.exitAt ?? t.qrAt, seconds: false)}'),
              ),
            ),
        ]);
      },
    );
  }
}

Future<GeoFix?> readLocationShown(BuildContext context) =>
    readLocation(context, spinner: AppLocalizations.of(context).gettingLocation);

/// The only GPS figure the operator sees: In site or Off site, when GPS is on.
class _SiteSign extends StatefulWidget {
  const _SiteSign({super.key, required this.service});
  final OperatorService service;

  @override
  State<_SiteSign> createState() => _SiteSignState();
}

class _SiteSignState extends State<_SiteSign> {
  var _on = false;
  var _busy = false;
  bool? _inside;

  @override
  void initState() {
    super.initState();
    widget.service.gpsMode().then((m) {
      if (mounted) setState(() => _on = m.isNotEmpty);
    });
  }

  Future<void> _check() async {
    if (_busy) return;
    setState(() => _busy = true);
    final fix = await readLocation(context);
    final inside = fix == null ? null : await widget.service.inSite(fix);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _inside = inside;
    });
    if (fix == null) toast(context, AppLocalizations.of(context).openSky);
  }

  @override
  Widget build(BuildContext context) {
    if (!_on) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final inside = _inside;
    final colour = inside == null ? null : (inside ? context.skin.success : context.skin.danger);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: OutlinedButton.icon(
        onPressed: _check,
        icon: _busy
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
            : Icon(Icons.location_on, color: colour),
        label: Text(_busy ? l.gettingLocation : inside == null ? l.checkSite : (inside ? l.inSite : l.offSite),
            style: TextStyle(color: colour)),
      ),
    );
  }
}
