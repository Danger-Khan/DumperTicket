// Author::ImaadUllahKhanYameen
// Widgets used by both apps: QR card, camera scanner, PIN dialog, page frame.
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/crypto/pin.dart';
import '../l10n/app_localizations.dart';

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
