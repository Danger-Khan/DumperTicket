// Author::ImaadUllahKhanYameen
// Site Engineer app: scan trips, register operators, tickets, reports, admin.
import 'package:cryptography/cryptography.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../core/checks/trip_checks.dart';
import '../core/crypto/key_store.dart';
import '../core/crypto/pin.dart';
import '../core/geo/geo.dart';
import '../core/loads/loads.dart';
import '../core/theme/app_theme.dart';
import '../core/time/pk_time.dart';
import '../l10n/app_localizations.dart';
import '../shared/device.dart';
import '../shared/home_widget.dart';
import '../shared/reports.dart';
import '../shared/tab_shell.dart';
import '../shared/ui.dart';
import 'admin_service.dart';
import 'admin_tab.dart';
import 'data/engineer_db.dart';
import 'ticket_service.dart';

const _skinNames = {
  AppSkin.nightBlue: 'Night blue',
  AppSkin.daylight: 'Daylight',
  AppSkin.midnightPurple: 'Midnight purple',
  AppSkin.safetyOrange: 'Safety orange',
};

class EngineerApp extends StatefulWidget {
  const EngineerApp({super.key, this.service});
  final TicketService? service; // tests pass an in-memory one

  @override
  State<EngineerApp> createState() => _EngineerAppState();
}

class _EngineerAppState extends State<EngineerApp> {
  late final service = widget.service ?? TicketService(EngineerDb());
  final keys = KeyStore();
  var _skin = AppSkin.nightBlue;
  SiteData? _site;
  SimpleKeyPair? _key;
  PinHash? _pin;
  var _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final site = await service.site();
    final key = await keys.load();
    final pin = PinHash.decode(await service.setting('pin'));
    final skin = await service.setting('skin');
    fingerprintOn = await service.setting('fingerprint') == '1';
    if (!mounted) return;
    setState(() {
      _site = site;
      _key = key;
      _pin = pin;
      _skin = AppSkin.values.asNameMap()[skin] ?? AppSkin.nightBlue;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        onGenerateTitle: (c) => AppLocalizations.of(c).engineerAppName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(_skin),
        locale: const Locale('en'), // engineer screens are English only for now
        supportedLocales: const [Locale('en')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Builder(builder: _home),
      );

  Widget _home(BuildContext context) {
    final site = _site, key = _key, pin = _pin;
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (site == null || key == null || pin == null) {
      return _Setup(onSave: (code, name, p) async {
        await keys.create();
        await service.setupSite(code: code, name: name, pin: p);
        await _load();
      });
    }
    return TabShell(tabs: [
      TabSpec(icon: Icons.home_outlined, label: 'Home', page: _HomeTab(service: service, site: site, keyPair: key)),
      TabSpec(icon: Icons.people_outline, label: 'Operators', page: _OperatorsTab(service: service, site: site, keyPair: key, pin: pin)),
      TabSpec(icon: Icons.description_outlined, label: 'Reports', page: _ReportsTab(service: service, site: site)),
      TabSpec(icon: Icons.admin_panel_settings_outlined, label: 'Admin', page: AdminTab(service: service, pin: pin, onChanged: _load)),
      TabSpec(
        icon: Icons.settings_outlined,
        label: 'Settings',
        page: Builder(
          builder: (context) => PageBody(children: [
            Text('${site.name} (${site.code})', style: Theme.of(context).textTheme.titleLarge),
            gap,
            const Text('Theme'),
            Wrap(spacing: 8, children: [
              for (final e in _skinNames.entries)
                ChoiceChip(
                  label: Text(e.value),
                  selected: _skin == e.key,
                  onSelected: (_) async {
                    setState(() => _skin = e.key);
                    await service.put('skin', e.key.name);
                  },
                ),
            ]),
            gap,
            SecuritySettings(
              stored: pin,
              onNewPin: (v) async {
                await service.changePin(v);
                await _load();
              },
              onFingerprint: (on) => service.put('fingerprint', on ? '1' : '0'),
            ),
            gap,
            Builder(builder: (c) {
              final l = AppLocalizations.of(c);
              return HomeWidgetButton(label: l.addWidget, help: l.widgetHelp);
            }),
            gap,
            const PrivacyButton.engineer(),
          ]),
        ),
      ),
    ]);
  }
}

class _Setup extends StatefulWidget {
  const _Setup({required this.onSave});
  final Future<void> Function(String code, String name, String pin) onSave;

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  final _name = TextEditingController(), _code = TextEditingController(text: 'STE'), _pin = TextEditingController();
  var _busy = false;

  Future<void> _save() async {
    final code = _code.text.trim().toUpperCase(), name = _name.text.trim();
    if (name.isEmpty || !RegExp(r'^[A-Z]{2,6}$').hasMatch(code) || !isValidPin(_pin.text)) {
      toast(context, 'Fill in the name, a letters-only code and a 4 to 6 number PIN');
      return;
    }
    setState(() => _busy = true);
    await widget.onSave(code, name, _pin.text);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: PageBody(children: [
          Text('Set up the site', style: Theme.of(context).textTheme.headlineMedium),
          gap,
          TextField(controller: _name, maxLength: 40, decoration: const InputDecoration(labelText: 'Site name')),
          TextField(controller: _code, maxLength: 6, decoration: const InputDecoration(labelText: 'Ticket code (2 to 6 letters)')),
          TextField(
              controller: _pin,
              obscureText: true,
              maxLength: 6,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Engineer PIN (4 to 6 numbers)')),
          gap,
          FilledButton(onPressed: _busy ? null : _save, child: const Text('Save')),
        ]),
      );
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.service, required this.site, required this.keyPair});
  final TicketService service;
  final SiteData site;
  final SimpleKeyPair keyPair;

  Future<void> _scan(BuildContext context) async {
    final raw = await scanQr(context, 'Scan exit QR');
    if (raw == null || !context.mounted) return;
    final scannedAt = DateTime.now();
    GeoFix? fix;
    if (await service.gpsMode() != GpsMode.off) {
      if (!context.mounted) return;
      fix = await readLocation(context, spinner: AppLocalizations.of(context).gettingLocation);
    }
    // The exit time is when the QR was scanned, not when GPS answered.
    final out = await service.record(raw, now: scannedAt, engineerGps: fix);
    final ticket = out.ticket;
    final receipt = ticket == null ? null : await service.receiptQr(ticket, keyPair);
    final op = ticket == null ? null : await service.db.findOperator(ticket.opId);
    final askFill = ticket != null && await service.featureOn('load_cost');
    if (!context.mounted) return;
    final again = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (_) => _ResultPage(
                outcome: out,
                receipt: receipt,
                operatorName: op?.name,
                onFill: askFill ? (fill) => service.saveFill(ticket.id, fill) : null)));
    if (again == true && context.mounted) await _scan(context);
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: service.db.select(service.db.tickets).watch(),
        builder: (context, snap) {
          final today = pkDayKey(DateTime.now());
          final list = (snap.data ?? <Ticket>[]).where((t) => t.dayKey == today).toList().reversed.toList();
          if (snap.hasData) updateHomeWidget(list.length, (n) => '$n ${n == 1 ? 'trip' : 'trips'} today', context.skin);
          return PageBody(children: [
            Text(site.name, style: Theme.of(context).textTheme.headlineMedium),
            Text(pkDateLabel(DateTime.now()), style: Theme.of(context).textTheme.bodySmall),
            gap,
            SizedBox(
              height: 120,
              child: FilledButton.icon(
                  onPressed: () => _scan(context), icon: const Icon(Icons.qr_code_scanner, size: 40), label: const Text('Scan exit QR')),
            ),
            gap,
            _BackupReminder(service: service, trips: list.length),
            Card(
                child: ListTile(
                    title: const Text('Trips today'),
                    trailing: Text('${list.length}', style: Theme.of(context).textTheme.headlineMedium))),
            for (final t in list)
              Card(
                  child: ListTile(
                      title: Text(t.ticketNo),
                      subtitle: Text('${t.plate} · ${t.opId}'),
                      trailing: Text(pkTimeLabel(t.scanAt, seconds: false)))),
          ]);
        },
      );
}

class _ResultPage extends StatelessWidget {
  const _ResultPage({required this.outcome, this.receipt, this.operatorName, this.onFill});
  final Future<void> Function(double fill)? onFill;
  final ScanOutcome outcome;
  final String? receipt;
  final String? operatorName;

  @override
  Widget build(BuildContext context) {
    final t = outcome.ticket;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(t == null ? 'Not accepted' : 'Ticket saved')),
      body: PageBody(children: [
        if (t == null) ...[
          Icon(Icons.cancel_outlined, size: 96, color: context.skin.danger),
          gap,
          Text(failureText(outcome.failure!), textAlign: TextAlign.center, style: text.titleLarge),
          const Text('No ticket was saved.', textAlign: TextAlign.center),
        ] else ...[
          Text(t.ticketNo, textAlign: TextAlign.center, style: text.headlineMedium),
          Text('${operatorName ?? t.opId} · ${t.plate} · exit ${pkTimeLabel(t.scanAt)}', textAlign: TextAlign.center),
          gap,
          const Text('Receipt: the operator scans this', textAlign: TextAlign.center),
          gap,
          QrCard(receipt!),
          if (onFill != null) ...[gap, _FillPicker(onPicked: onFill!)],
        ],
        gap,
        FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Scan next dumper')),
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Back to home')),
      ]),
    );
  }
}

class _OperatorsTab extends StatelessWidget {
  const _OperatorsTab({required this.service, required this.site, required this.keyPair, required this.pin});
  final TicketService service;
  final SiteData site;
  final SimpleKeyPair keyPair;
  final PinHash pin;

  Future<void> _showSiteQr(BuildContext context) async {
    final qr = await service.siteQr(site, keyPair);
    if (!context.mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Site QR')),
          body: PageBody(children: [const Text('The operator scans this once.', textAlign: TextAlign.center), gap, QrCard(qr)]),
        ),
      ),
    );
  }

  Future<void> _register(BuildContext context) async {
    if (!await askPin(context, pin) || !context.mounted) return;
    final raw = await scanQr(context, 'Scan registration QR');
    if (raw == null || !context.mounted) return;
    final r = await service.readRegistration(raw);
    if (!context.mounted) return;
    if (r == null) {
      toast(context, 'That is not a registration QR');
      return;
    }
    final old = await service.db.findOperator(r.opId);
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(old == null ? 'Register operator?' : 'Replace ${r.opId}?'),
        content: Text('${r.name}\n${r.opId}\n${r.plate}${old == null ? '' : '\n\nWas: ${old.name}, ${old.plate}'}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Approve')),
        ],
      ),
    );
    if (ok != true) return;
    await service.saveOperator(r);
    if (context.mounted) await _showSiteQr(context);
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: service.db.select(service.db.operators).watch(),
        builder: (context, snap) => PageBody(children: [
          FilledButton.icon(
              onPressed: () => _register(context), icon: const Icon(Icons.person_add_alt), label: const Text('Register operator')),
          gap,
          OutlinedButton.icon(onPressed: () => _showSiteQr(context), icon: const Icon(Icons.qr_code), label: const Text('Show site QR')),
          gap,
          for (final o in snap.data ?? <Operator>[])
            Card(
              child: SwitchListTile(
                title: Text(o.name),
                subtitle: Text('${o.opId} · ${o.plate}${o.active ? '' : ' · inactive'}'),
                value: o.active,
                onChanged: (v) async {
                  if (await askPin(context, pin)) await service.setActive(o.opId, v);
                },
              ),
            ),
        ]),
      );
}

class _ReportsTab extends StatelessWidget {
  const _ReportsTab({required this.service, required this.site});
  final TicketService service;
  final SiteData site;

  Future<void> _report(BuildContext context, String kind, int length) async {
    final picked =
        await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2026), lastDate: DateTime.now());
    if (picked == null) return;
    final day = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    final period = day.substring(0, length);
    final list = await service.ticketsFor(period);
    if (!context.mounted) return;
    if (list.isEmpty) {
      toast(context, 'No tickets for $period');
      return;
    }
    final perPlate = <String, int>{};
    for (final t in list) {
      perPlate[t.plate] = (perPlate[t.plate] ?? 0) + 1;
    }
    final withLoads = await service.featureOn('load_cost');
    final loads = {if (withLoads) for (final l in await service.db.select(service.db.loads).get()) l.ticketId: l};
    var tonnes = 0.0, cost = 0.0;
    for (final t in list) {
      tonnes += loads[t.id]?.tonnes ?? 0;
      cost += loads[t.id]?.costPkr ?? 0;
    }
    final gpsUsed = list.any((t) => t.distanceM != null);
    await sharePdfReport(
      title: '${site.name}: $kind report',
      subtitle: period,
      fileName: '${site.code}_${kind}_$period.pdf',
      summary: [
        'Total trips: ${list.length}',
        if (withLoads) 'Load: ${tonnes.toStringAsFixed(1)} t · Cost: PKR ${cost.toStringAsFixed(0)} (estimates unless weighed)',
        for (final e in perPlate.entries) '${e.key}: ${e.value}',
      ],
      headers: [
        'Date', 'Ticket', 'Operator', 'Plate', 'QR made', 'Exit',
        if (gpsUsed) 'Phones apart',
        if (withLoads) ...['Tonnes', 'Source', 'PKR'],
      ],
      rows: [
        for (final t in list)
          [
            pkDateLabel(t.scanAt), t.ticketNo, t.opId, t.plate, pkTimeLabel(t.qrAt), pkTimeLabel(t.scanAt),
            if (gpsUsed) t.distanceM == null ? '-' : '${t.distanceM} m',
            if (withLoads) ...[
              loads[t.id]?.tonnes?.toStringAsFixed(1) ?? '-',
              loads[t.id]?.source ?? '-',
              loads[t.id]?.costPkr?.toStringAsFixed(0) ?? '-',
            ],
          ]
      ],
    );
  }

  @override
  Widget build(BuildContext context) => PageBody(children: [
        for (final (kind, label, length) in [('daily', 'Daily', 10), ('monthly', 'Monthly', 7), ('yearly', 'Yearly', 4)]) ...[
          FilledButton.icon(
              onPressed: () => _report(context, kind, length), icon: const Icon(Icons.picture_as_pdf_outlined), label: Text('$label PDF')),
          gap,
        ],
        OutlinedButton.icon(
            icon: const Icon(Icons.flag_outlined), label: const Text('Record checks'), onPressed: () => _checks(context)),
      ]);

  Future<void> _checks(BuildContext context) async {
    if (!await service.featureOn('record_checks')) {
      if (context.mounted) toast(context, 'Turn on Record checks in Admin → Feature lab');
      return;
    }
    final report = await service.riskReport();
    if (!context.mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Record checks')),
          body: PageBody(children: [
            const Text('Flags are reasons to look, not proof of wrongdoing.'),
            gap,
            if (report.isEmpty) const Text('Nothing to look at.'),
            for (final r in report)
              Card(
                child: ListTile(
                  title: Text('${r.opId} · ${r.dayKey}'),
                  subtitle: Text(r.flags.map((f) => f.reason).join('\n')),
                  trailing: Text('${r.score}', style: const TextStyle(fontSize: 24)),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

/// Load estimate: the engineer taps how full the dumper is.
class _FillPicker extends StatefulWidget {
  const _FillPicker({required this.onPicked});
  final Future<void> Function(double fill) onPicked;

  @override
  State<_FillPicker> createState() => _FillPickerState();
}

class _FillPickerState extends State<_FillPicker> {
  double? _fill;

  @override
  Widget build(BuildContext context) => Column(children: [
        const Text('How full was the dumper?'),
        Wrap(spacing: 8, alignment: WrapAlignment.center, children: [
          for (final f in fillLevels)
            ChoiceChip(
              label: Text(f == 0 ? 'Empty' : f == 0.5 ? 'Half' : f == 1 ? 'Full' : 'Three-quarters'),
              selected: _fill == f,
              onSelected: (_) async {
                await widget.onPicked(f);
                if (mounted) setState(() => _fill = f);
              },
            ),
        ]),
      ]);
}

/// From 18:00, reminds the engineer when today's tickets have no backup yet.
class _BackupReminder extends StatelessWidget {
  const _BackupReminder({required this.service, required this.trips});
  final TicketService service;
  final int trips;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: (service.db.select(service.db.settings)..where((s) => s.key.equals('last_backup'))).watchSingleOrNull(),
        builder: (context, snap) {
          final now = DateTime.now();
          final due = trips > 0 && now.toUtc().add(pkOffset).hour >= 18 && snap.data?.value != pkDayKey(now);
          if (!due) return const SizedBox.shrink();
          return Card(
            child: ListTile(
              leading: const Icon(Icons.save_alt),
              title: const Text("Back up today's records"),
              onTap: () => exportBackupFile(context, service),
            ),
          );
        },
      );
}
