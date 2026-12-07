// Author::ImaadUllahKhanYameen
// Widgets used by both apps: QR card, camera scanner, PIN dialog, page frame.
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/crypto/pin.dart';
import '../l10n/app_localizations.dart';
import 'device.dart';

const gap = SizedBox(height: 16);

/// QR codes are always dark on white, whatever the theme.
class QrCard extends StatelessWidget {
  const QrCard(this.data, {super.key});
  final String data;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: AspectRatio(aspectRatio: 1, child: QrImageView(data: data, backgroundColor: Colors.white)),
          ),
        ),
      );
}

/// Scrolling page body, content up to 560 px wide.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(padding: const EdgeInsets.all(20), children: children),
          ),
        ),
      );
}

class _ScanPage extends StatefulWidget {
  const _ScanPage(this.title);
  final String title;

  @override
  State<_ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<_ScanPage> {
  var _done = false;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: MobileScanner(
          onDetect: (capture) {
            final text = capture.barcodes.firstOrNull?.rawValue;
            if (_done || text == null) return;
            _done = true;
            Navigator.pop(context, text);
          },
        ),
      );
}

var _cameraExplained = false;

/// Tests and the walkthrough renderer supply the scanned text here; null = use the camera.
Future<String?> Function(String title)? scanOverride;

/// The app's own pop-up first, then the scanner (Android asks for the camera there).
Future<String?> scanQr(BuildContext context, String title) async {
  if (scanOverride != null) return scanOverride!(title);
  final l = AppLocalizations.of(context);
  if (!_cameraExplained) {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        icon: const Icon(Icons.photo_camera_outlined, size: 40),
        content: Text(l.cameraWhy),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.notNow)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.go)),
        ],
      ),
    );
    if (ok != true || !context.mounted) return null;
    _cameraExplained = true;
  }
  return Navigator.push<String>(context, MaterialPageRoute(builder: (_) => _ScanPage(title)));
}

/// Set from Settings. When on, PIN screens also offer the phone's fingerprint.
var fingerprintOn = false;

// Kept for the whole app run, so closing the dialog doesn't reset the count.
var _failures = 0;
DateTime? _lockedUntil;

/// PIN entry with lock-out after wrong tries.
class PinForm extends StatefulWidget {
  const PinForm({super.key, required this.stored, required this.onOk});
  final PinHash stored;
  final VoidCallback onOk;

  @override
  State<PinForm> createState() => _PinFormState();
}

class _PinFormState extends State<PinForm> {
  final _text = TextEditingController();
  String? _error;
  var _busy = false;

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    if (_busy) return;
    if (_lockedUntil != null && DateTime.now().isBefore(_lockedUntil!)) {
      setState(() => _error = l.waitTry);
      return;
    }
    _busy = true;
    final ok = await checkPin(_text.text, widget.stored);
    _busy = false;
    if (!mounted) return;
    if (ok) {
      _failures = 0;
      widget.onOk();
      return;
    }
    _failures++;
    _lockedUntil = DateTime.now().add(pinLockout(_failures));
    _text.clear();
    setState(() => _error = l.wrongPin);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(
        controller: _text,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        maxLength: 6,
        textAlign: TextAlign.center,
        decoration: InputDecoration(labelText: l.enterPin, errorText: _error),
        onSubmitted: (_) => _submit(),
      ),
      gap,
      FilledButton.icon(onPressed: _submit, icon: const Icon(Icons.lock_open), label: Text(l.go)),
      if (fingerprintOn) ...[
        gap,
        OutlinedButton.icon(
          icon: const Icon(Icons.fingerprint),
          label: Text(l.fingerprint),
          onPressed: () async {
            if (await checkFingerprint(l.fingerprint) && mounted) {
              _failures = 0;
              widget.onOk();
            }
          },
        ),
      ],
    ]);
  }
}

Future<bool> askPin(BuildContext context, PinHash stored) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(content: SizedBox(width: 300, child: PinForm(stored: stored, onOk: () => Navigator.pop(c, true)))),
    ) ??
    false;

void toast(BuildContext context, String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

/// Change PIN and fingerprint switch, used by both Settings tabs.
class SecuritySettings extends StatefulWidget {
  const SecuritySettings({super.key, required this.stored, required this.onNewPin, required this.onFingerprint});
  final PinHash stored;
  final Future<void> Function(String pin) onNewPin;
  final Future<void> Function(bool on) onFingerprint;

  @override
  State<SecuritySettings> createState() => _SecuritySettingsState();
}

class _SecuritySettingsState extends State<SecuritySettings> {
  Future<void> _changePin() async {
    final l = AppLocalizations.of(context);
    if (!await askPin(context, widget.stored) || !mounted) return;
    final text = TextEditingController();
    final pin = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        content: TextField(
            controller: text,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: InputDecoration(labelText: l.newPin)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l.notNow)),
          TextButton(onPressed: () => isValidPin(text.text) ? Navigator.pop(c, text.text) : null, child: Text(l.save)),
        ],
      ),
    );
    if (pin == null) return;
    await widget.onNewPin(pin);
    if (mounted) toast(context, l.pinChanged);
  }

  Future<void> _fingerprint(bool on) async {
    final l = AppLocalizations.of(context);
    if (on) {
      if (!await fingerprintAvailable()) {
        if (mounted) toast(context, l.noFingerprint);
        return;
      }
      // Turning it on needs the PIN and one successful touch.
      if (!mounted || !await askPin(context, widget.stored) || !await checkFingerprint(l.fingerprint)) return;
    }
    await widget.onFingerprint(on);
    if (mounted) setState(() => fingerprintOn = on);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OutlinedButton.icon(icon: const Icon(Icons.lock_reset), label: Text(l.changePin), onPressed: _changePin),
      SwitchListTile(
          contentPadding: EdgeInsets.zero,
          secondary: const Icon(Icons.fingerprint),
          title: Text(l.fingerprint),
          value: fingerprintOn,
          onChanged: _fingerprint),
    ]);
  }
}

/// Privacy summary, the address of the full policy and the open-source licences.
/// Shown as text because the apps have no internet access.
class PrivacyButton extends StatelessWidget {
  /// Each app has its own policy page.
  const PrivacyButton.operator({super.key})
      : appName = 'Dumper Operator',
        page = 'operator-privacy.html';
  const PrivacyButton.engineer({super.key})
      : appName = 'Dumper Site Engineer',
        page = 'site-privacy.html';

  final String appName;
  final String page;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return OutlinedButton.icon(
      icon: const Icon(Icons.privacy_tip_outlined),
      label: Text(l.privacy),
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) => Scaffold(
            appBar: AppBar(title: Text(l.privacy)),
            body: PageBody(children: [
              Text(l.privacyText),
              gap,
              SelectableText('https://danger-khan.github.io/dumper-ticket/$page', textDirection: TextDirection.ltr),
              gap,
              const SelectableText('yameenimaad@gmail.com', textDirection: TextDirection.ltr),
              gap,
              OutlinedButton.icon(
                  icon: const Icon(Icons.article_outlined),
                  label: Text(l.licences),
                  onPressed: () => showLicensePage(context: c, applicationName: appName)),
            ]),
          ),
        ),
      ),
    );
  }
}
