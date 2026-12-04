// Author::ImaadUllahKhanYameen
// Colour themes from design/README.md. The Operator app uses Night blue only.
import 'package:material_ui/material_ui.dart';

enum AppSkin { nightBlue, daylight, midnightPurple, safetyOrange }

@immutable
class SkinTokens extends ThemeExtension<SkinTokens> {
  const SkinTokens({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.border,
    required this.nav,
    required this.text,
    required this.muted,
    required this.accentText,
    required this.primary,
    required this.accent,
    required this.success,
    required this.danger,
    required this.dangerBg,
    required this.dangerText,
    required this.avatar,
    required this.disabled,
    required this.brightness,
  });

  final Color bg, surface, surface2, border, nav, text, muted, accentText, primary, accent;
  final Color success, danger, dangerBg, dangerText, avatar, disabled;
  final Brightness brightness;

  static const nightBlue = SkinTokens(
    bg: Color(0xFF0B1220), surface: Color(0xFF131C2E), surface2: Color(0xFF1B2740), border: Color(0xFF26344F),
    nav: Color(0xFF0F1828), text: Color(0xFFE8EEF8), muted: Color(0xFF9AA8BF), accentText: Color(0xFF60A5FA),
    primary: Color(0xFF2563EB), accent: Color(0xFF3B82F6), success: Color(0xFF4ADE80), danger: Color(0xFFF87171),
    dangerBg: Color(0xFF2A1418), dangerText: Color(0xFFF3D3D3), avatar: Color(0xFF1E3A6E), disabled: Color(0xFF5B6A84),
    brightness: Brightness.dark,
  );

  static const daylight = SkinTokens(
    bg: Color(0xFFF3F5F9), surface: Color(0xFFFFFFFF), surface2: Color(0xFFE6EBF3), border: Color(0xFFCBD4E1),
    nav: Color(0xFFFFFFFF), text: Color(0xFF0B1220), muted: Color(0xFF46546B), accentText: Color(0xFF1D4ED8),
    primary: Color(0xFF1D4ED8), accent: Color(0xFF2563EB), success: Color(0xFF15803D), danger: Color(0xFFB91C1C),
    dangerBg: Color(0xFFFEF2F2), dangerText: Color(0xFF7F1D1D), avatar: Color(0xFFDBE6FB), disabled: Color(0xFFA3AEC0),
    brightness: Brightness.light,
  );

  static const midnightPurple = SkinTokens(
    bg: Color(0xFF0E0B1A), surface: Color(0xFF17132A), surface2: Color(0xFF221C3B), border: Color(0xFF332A55),
    nav: Color(0xFF120E22), text: Color(0xFFEEEAF8), muted: Color(0xFFA69CC4), accentText: Color(0xFFA78BFA),
    primary: Color(0xFF6D28D9), accent: Color(0xFF8B5CF6), success: Color(0xFF4ADE80), danger: Color(0xFFF87171),
    dangerBg: Color(0xFF2A1420), dangerText: Color(0xFFF3D3DD), avatar: Color(0xFF3B2A6E), disabled: Color(0xFF5E5680),
    brightness: Brightness.dark,
  );

  static const safetyOrange = SkinTokens(
    bg: Color(0xFF121416), surface: Color(0xFF1B1E22), surface2: Color(0xFF262A30), border: Color(0xFF343A42),
    nav: Color(0xFF16191C), text: Color(0xFFF1F3F5), muted: Color(0xFFA8B0BA), accentText: Color(0xFFFB923C),
    primary: Color(0xFFC2410C), accent: Color(0xFFF97316), success: Color(0xFF4ADE80), danger: Color(0xFFFB7185),
    dangerBg: Color(0xFF2B1519), dangerText: Color(0xFFF6D2D6), avatar: Color(0xFF4A2A12), disabled: Color(0xFF5D646E),
    brightness: Brightness.dark,
  );

  static SkinTokens of(AppSkin s) => switch (s) {
        AppSkin.nightBlue => nightBlue,
        AppSkin.daylight => daylight,
        AppSkin.midnightPurple => midnightPurple,
        AppSkin.safetyOrange => safetyOrange,
      };

  @override
  SkinTokens copyWith() => this;

  @override
  SkinTokens lerp(SkinTokens? other, double t) => t < 0.5 || other == null ? this : other;
}

extension SkinX on BuildContext {
  SkinTokens get skin => Theme.of(this).extension<SkinTokens>()!;
}

/// [large] = Operator app: body text 18 px or larger, big touch targets.
ThemeData buildTheme(AppSkin skin, {bool large = false}) {
  final c = SkinTokens.of(skin);
  final base = large ? 18.0 : 15.0;
  final scheme = ColorScheme(
    brightness: c.brightness,
    primary: c.primary,
    onPrimary: Colors.white,
    secondary: c.accent,
    onSecondary: Colors.white,
    error: c.danger,
    onError: Colors.white,
    surface: c.surface,
    onSurface: c.text,
  );
  final text = TextTheme(
    headlineMedium: TextStyle(fontSize: large ? 30 : 26, fontWeight: FontWeight.w700, color: c.text),
    titleLarge: TextStyle(fontSize: large ? 24 : 20, fontWeight: FontWeight.w700, color: c.text),
    titleMedium: TextStyle(fontSize: base + 2, fontWeight: FontWeight.w600, color: c.text),
    bodyLarge: TextStyle(fontSize: base + 1, color: c.text),
    bodyMedium: TextStyle(fontSize: base, color: c.text),
    bodySmall: TextStyle(fontSize: large ? 18 : 13, color: c.muted),
    labelLarge: TextStyle(fontFamily: 'Inter', fontFamilyFallback: const ['NotoNaskhArabic'], fontSize: large ? 20 : 16, fontWeight: FontWeight.w600),
  );
  final radius = BorderRadius.circular(large ? 20 : 14);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.bg,
    fontFamily: 'Inter',
    // Urdu / Pashto text falls back to these bundled fonts.
    fontFamilyFallback: const ['NotoNaskhArabic'],
    textTheme: text,
    extensions: [c],
    appBarTheme: AppBarTheme(backgroundColor: c.bg, foregroundColor: c.text, elevation: 0, centerTitle: false),
    cardTheme: CardThemeData(
      color: c.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: radius, side: BorderSide(color: c.border)),
    ),
    dividerTheme: DividerThemeData(color: c.border, thickness: 1),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.nav,
      indicatorColor: c.surface2,
      labelTextStyle: WidgetStatePropertyAll(TextStyle(fontSize: large ? 16 : 13, color: c.muted)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: c.primary,
        foregroundColor: Colors.white,
        minimumSize: Size.fromHeight(large ? 64 : 52),
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.text,
        side: BorderSide(color: c.accent),
        minimumSize: Size.fromHeight(large ? 64 : 52),
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: text.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      border: OutlineInputBorder(borderRadius: radius, borderSide: BorderSide(color: c.border)),
      enabledBorder: OutlineInputBorder(borderRadius: radius, borderSide: BorderSide(color: c.border)),
    ),
  );
}
