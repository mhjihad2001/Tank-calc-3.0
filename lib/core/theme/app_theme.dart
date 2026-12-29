import 'package:material_ui/material_ui.dart';

/// Industrial/refinery theme: deep teal + amber accent, Material 3,
/// comfortable tap targets for gloved/field use.
abstract final class AppTheme {
  static const Color _seed = Color(0xFF0E5A5A); // deep refinery teal
  static const Color _accent = Color(0xFFF2A007); // safety amber

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    ).copyWith(secondary: _accent);
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      visualDensity: VisualDensity.comfortable,
    );
    return base.copyWith(
      // Glyph fallback for characters Roboto lacks (e.g. → in module names).
      textTheme: base.textTheme.apply(
        fontFamilyFallback: const [
          'Noto Sans',
          'DejaVu Sans',
          'Segoe UI',
          'Helvetica Neue',
          'Arial',
        ],
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
