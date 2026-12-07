// Author::ImaadUllahKhanYameen
// Admin tab: site rules, GPS, backup, failed scans and the Feature lab.
// Every change asks for the engineer's PIN and is written to the change log.
import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/checks/trip_checks.dart';
import '../core/crypto/pin.dart';
import '../core/loads/loads.dart';
import '../core/time/pk_time.dart';
import '../l10n/app_localizations.dart';
import '../shared/device.dart';
import '../shared/ui.dart';
import 'admin_service.dart';
import 'data/engineer_db.dart';
import 'ticket_service.dart';

/// Opens Android's share sheet with a text file (save to Files, USB, WhatsApp).
Future<bool> shareTextFile(String name, String content) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$name');
  await file.writeAsString(content);
  final result = await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
  return result.status != ShareResultStatus.dismissed;
}

Future<void> exportBackupFile(BuildContext context, TicketService service) async {
  final site = (await service.site())!;
  final shared = await shareTextFile(
      '${site.code}_backup_${pkDayKey(DateTime.now())}.json', await service.exportBackup());
  if (shared) await service.noteBackup();
}

class AdminTab extends StatefulWidget {
  const AdminTab({super.key, required this.service, required this.pin, required this.onChanged});
  final TicketService service;
  final PinHash pin;
  final Future<void> Function() onChanged; // reload the app after a site change or restore

  @override
  State<AdminTab> createState() => _AdminTabState();
}

class _AdminTabState extends State<AdminTab> {
  TicketService get service => widget.service;
  Map<String, String> _v = {};

  @override
  void initState() {
    super.initState();
    _read();
  }

  @override
  void didUpdateWidget(AdminTab old) {
    super.didUpdateWidget(old);
    _read();
  }

  Future<void> _read() async {
    final site = await service.site();
    if (site == null) return;
    final load = await service.loadSettings();
    final v = {
      'name': site.name,
      'radius': '${site.radiusM}',
      'exit': site.exitLat == null ? 'Not set' : '${site.exitLat!.toStringAsFixed(5)}, ${site.exitLng!.toStringAsFixed(5)}',
      'gps': await service.feature('gps'),
      'qr_valid_min': '${await service.numberSetting('qr_valid_min', 5)}',
      'clock_tol_min': '${await service.numberSetting('clock_tol_min', 2)}',
      'phone_distance_m': '${await service.numberSetting('phone_distance_m', 100)}',
      'min_cycle_min': '${await service.numberSetting('min_cycle_min', 20)}',
      'work_start': '${await service.numberSetting('work_start', 6)}',
      'work_end': '${await service.numberSetting('work_end', 20)}',
      'capacity_m3': '${load.capacityM3}',
      'density': '${load.densityTpm3}',
      'rate': '${load.rate}',
      'rate_type': load.rateType.name,
      'last_backup': await service.setting('last_backup') ?? 'Never',
      for (final f in featureNames.keys) f: await service.feature(f),
    };
    if (mounted) setState(() => _v = v);
  }

  Future<bool> _allowed() async => await askPin(context, widget.pin) && mounted;

  Future<void> _done() async {
    await widget.onChanged();
    await _read();
  }

  Future<String?> _ask(String label, String current, {bool number = true}) {
    final text = TextEditingController(text: current);
    return showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        content: TextField(
            controller: text,
            autofocus: true,
            keyboardType: number ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
            decoration: InputDecoration(labelText: label)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, text.text.trim()), child: const Text('Save')),
        ],
      ),
    );
  }

  Future<void> _number(String key, String label, {required num min, required num max, bool whole = true}) async {
    if (!await _allowed()) return;
    final text = await _ask('$label ($min to $max)', _v[key] ?? '');
    if (text == null || !mounted) return;
    final n = whole ? int.tryParse(text) : double.tryParse(text);
    if (n == null || n < min || n > max) {
      toast(context, 'Enter a number from $min to $max');
      return;
    }
    if (key == 'radius') {
      await service.setRadius(n.toInt());
    } else {
      await service.changeSetting(key, '$n');
    }
    await _done();
  }

  Future<void> _rename() async {
    if (!await _allowed()) return;
    final name = await _ask('Site name', _v['name'] ?? '', number: false);
    if (name == null || name.isEmpty || name.length > 40) return;
    await service.setSiteName(name);
    await _done();
  }

  Future<void> _gps(String mode) async {
    if (!await _allowed()) return;
    if (mode != 'off' && (await service.site())!.exitLat == null) {
      if (mounted) toast(context, 'First stand at the exit and tap "Use my location"');
      return;
    }
    await service.setFeature('gps', mode);
    await _done();
    if (mounted) toast(context, 'Saved. Each operator must scan the site QR again.');
  }

  Future<void> _setExit() async {
    if (!await _allowed()) return;
    final fix = await readLocation(context, spinner: AppLocalizations.of(context).gettingLocation);
    if (!mounted) return;
    if (fix == null || fix.mocked) {
      toast(context, fix == null ? 'No GPS. Move to open sky.' : 'Turn off the fake location app.');
      return;
    }
    await service.setExitPoint(fix.lat, fix.lng);
    await _done();
    if (mounted) toast(context, 'Exit point saved (±${fix.accuracyM.round()} m)');
  }

  Future<void> _restore() async {
    if (!await _allowed()) return;
    final picked = await openFile(acceptedTypeGroups: const [
      XTypeGroup(label: 'Backup', mimeTypes: ['application/json', 'application/octet-stream', 'text/plain'])
    ]);
    if (picked == null || !mounted) return;
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Restore this backup?'),
        content: const Text('It replaces ALL records on this phone. Operators must then scan this phone\'s site QR.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Restore')),
        ],
      ),
    );
    if (yes != true) return;
    try {
      if (await picked.length() > 100 * 1024 * 1024) throw const BackupError('That file is too large.');
      final count = await service.restoreBackup(utf8.decode(await picked.readAsBytes()));
      await _done();
      if (mounted) toast(context, 'Restored $count tickets');
    } on BackupError catch (e) {
      if (mounted) toast(context, e.message);
    } on FormatException {
      if (mounted) toast(context, 'That is not a backup file.');
    }
  }

  Future<void> _import() async {
    if (!await _allowed()) return;
    final picked = await openFile();
    if (picked == null) return;
    try {
      if (await picked.length() > 5 * 1024 * 1024) throw const FormatException('file too large');
      final r = await service.importReadings(picked.name, utf8.decode(await picked.readAsBytes()));
      if (mounted) toast(context, '${r.read} readings, ${r.matched} matched to tickets, ${r.skipped} skipped');
    } on FormatException catch (e) {
      if (mounted) toast(context, 'Could not read the file: ${e.message}');
    }
  }

  Future<void> _exportFailed() async {
    final rows = await service.db.select(service.db.failedScans).get();
    final text = StringBuffer('date,time,reason,operator,plate\r\n');
    for (final f in rows) {
      text.write('${pkDateLabel(f.at)},${pkTimeLabel(f.at)},${f.reason},${f.opId ?? ''},${f.plate ?? ''}\r\n');
    }
    await shareTextFile('failed_scans_${pkDayKey(DateTime.now())}.csv', text.toString());
  }

  Widget _row(String label, String key, VoidCallback onTap) => ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      trailing: Text(_v[key] ?? '…', style: Theme.of(context).textTheme.titleMedium),
      onTap: onTap);

  Widget _title(String text) => Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8), child: Text(text, style: Theme.of(context).textTheme.titleLarge));

  @override
  Widget build(BuildContext context) {
    final gps = _v['gps'] ?? 'off';
    return PageBody(children: [
      _title('Site rules'),
      _row('Site name', 'name', _rename),
      _row('QR valid for (minutes)', 'qr_valid_min', () => _number('qr_valid_min', 'Minutes', min: 1, max: 60)),
      _row('Clock tolerance (minutes)', 'clock_tol_min', () => _number('clock_tol_min', 'Minutes', min: 0, max: 15)),

      _title('GPS same-site check'),
      Wrap(spacing: 8, children: [
        for (final (value, label) in [('off', 'Off'), ('record', 'Record only'), ('enforce', 'Enforce')])
          ChoiceChip(label: Text(label), selected: gps == value, onSelected: (_) => _gps(value)),
      ]),
      gap,
      OutlinedButton.icon(icon: const Icon(Icons.my_location), label: const Text('Use my location as the exit'), onPressed: _setExit),
      _row('Exit point', 'exit', _setExit),
      _row('Site area (metres)', 'radius', () => _number('radius', 'Metres', min: 30, max: 2000)),
      _row('Most distance between phones (m)', 'phone_distance_m',
          () => _number('phone_distance_m', 'Metres', min: 20, max: 1000)),

      _title('Backup'),
      Text('Last backup: ${_v['last_backup'] ?? '…'}'),
      gap,
      FilledButton.icon(
          icon: const Icon(Icons.save_alt),
          label: const Text('Export backup'),
          onPressed: () async {
            if (!await _allowed() || !context.mounted) return;
            await exportBackupFile(context, service);
            await _read();
          }),
      gap,
      OutlinedButton.icon(icon: const Icon(Icons.restore), label: const Text('Restore from a file'), onPressed: _restore),
      const Padding(
        padding: EdgeInsets.only(top: 8),
        child: Text('The file holds names, plates and trips and is not encrypted. Keep it private.'),
      ),

      _title('Records'),
      OutlinedButton.icon(
        icon: const Icon(Icons.verified_outlined),
        label: const Text('Check records for tampering'),
        onPressed: () async {
          final bad = await service.checkChain();
          if (context.mounted) toast(context, bad < 0 ? 'All tickets are intact' : 'Records changed from saved ticket ${bad + 1}');
        },
      ),
      gap,
      OutlinedButton.icon(icon: const Icon(Icons.history), label: const Text('Change log'), onPressed: _showLog),
      gap,
      OutlinedButton.icon(icon: const Icon(Icons.ios_share), label: const Text('Export failed scans'), onPressed: _exportFailed),

      _title('Feature lab'),
      const Text('All are Off until you turn them on for this site.'),
      for (final e in featureNames.entries)
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(e.value),
          value: (_v[e.key] ?? 'off') != 'off',
          onChanged: (on) async {
            if (!await _allowed()) return;
            await service.setFeature(e.key, on ? 'on' : 'off');
            await _done();
          },
        ),
      const Text('Offline map and ESP32 Bluetooth sensor: not available in this version.'),
      if (_v['load_cost'] == 'on') ...[
        _row('Dumper capacity (m³)', 'capacity_m3', () => _number('capacity_m3', 'm³', min: 1, max: 100, whole: false)),
        _row('Material density (t/m³)', 'density', () => _number('density', 't/m³', min: 0.1, max: 5, whole: false)),
        Wrap(spacing: 8, children: [
          for (final (type, label) in [(RateType.perTrip, 'Per trip'), (RateType.perTonne, 'Per tonne'), (RateType.perM3, 'Per m³')])
            ChoiceChip(
                label: Text(label),
                selected: _v['rate_type'] == type.name,
                onSelected: (_) async {
                  if (!await _allowed()) return;
                  await service.changeSetting('rate_type', type.name);
                  await _done();
                }),
        ]),
        _row('Rate (PKR)', 'rate', () => _number('rate', 'PKR', min: 0, max: 1000000, whole: false)),
      ],
      if (_v['record_checks'] == 'on') ...[
        _row('Shortest normal cycle (minutes)', 'min_cycle_min', () => _number('min_cycle_min', 'Minutes', min: 1, max: 240)),
        _row('Work starts (hour)', 'work_start', () => _number('work_start', 'Hour', min: 0, max: 23)),
        _row('Work ends (hour)', 'work_end', () => _number('work_end', 'Hour', min: 1, max: 24)),
      ],
      if (_v['sensors'] == 'on') ...[
        gap,
        OutlinedButton.icon(
            icon: const Icon(Icons.upload_file), label: const Text('Import weighbridge file'), onPressed: _import),
        const Text('CSV or JSON with plate, time, weight_kg. Time is Pakistan time.'),
      ],

      _title('Failed scans'),
      StreamBuilder(
        stream: service.db.select(service.db.failedScans).watch(),
        builder: (context, snap) => Column(children: [
          for (final f in (snap.data ?? <FailedScan>[]).reversed.take(50))
            Card(
                child: ListTile(
                    title: Text(failureText(ScanFailure.values.asNameMap()[f.reason] ?? ScanFailure.unreadable)),
                    subtitle: Text('${pkDateLabel(f.at)} ${pkTimeLabel(f.at)}  ${f.opId ?? ''} ${f.plate ?? ''}'))),
        ]),
      ),
    ]);
  }

  Future<void> _showLog() async {
    final rows = await service.db.select(service.db.adminLog).get();
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Change log')),
          body: PageBody(children: [
            if (rows.isEmpty) const Text('No changes yet.'),
            for (final r in rows.reversed)
              ListTile(
                  title: Text(r.setting),
                  subtitle: Text('${r.oldValue ?? '-'} → ${r.newValue ?? '-'}'),
                  trailing: Text('${pkDateLabel(r.at)}\n${pkTimeLabel(r.at, seconds: false)}')),
          ]),
        ),
      ),
    );
  }
}
