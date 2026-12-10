// Author::ImaadUllahKhanYameen
// Android home-screen widget: how many trips today, nothing else. No names, plates, ticket numbers or places.
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import '../core/time/pk_time.dart';
import 'ui.dart';

const _channel = MethodChannel('dumper/widget');
String _last = '';

String _hex(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// [line] writes the count in the app's language; it is also used with 0 once the day is over.
String homeWidgetData(int trips, String Function(int n) line, SkinTokens skin) => jsonEncode({
      'day': pkDayKey(DateTime.now()),
      'lines': [line(trips)],
      'stale': [line(0)],
      'bg': _hex(skin.surface),
      'ink': _hex(skin.text),
      'accent': _hex(skin.accentText),
    });

void updateHomeWidget(int trips, String Function(int n) line, SkinTokens skin) {
  final data = homeWidgetData(trips, line, skin);
  if (data == _last) return;
  _last = data;
  _channel.invokeMethod<bool>('save', data).catchError((_) => false); // tests and old launchers have no widget
}

class HomeWidgetButton extends StatelessWidget {
  const HomeWidgetButton({super.key, required this.label, required this.help});
  final String label, help;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
        icon: const Icon(Icons.widgets_outlined),
        label: Text(label),
        onPressed: () async {
          final asked = await _channel.invokeMethod<bool>('pin').catchError((_) => false);
          if (asked != true && context.mounted) toast(context, help);
        },
      );
}
