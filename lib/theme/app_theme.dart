import 'package:material_ui/material_ui.dart';

/// The app's light and dark themes.
/// Text sizes are not fixed, so the phone's font size setting still works.
class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colors = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: brightness,
      contrastLevel: 0.5, // stronger contrast between text and background
    );

    return ThemeData(
      colorScheme: colors,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
      ),
      filledButtonTheme: FilledButtonThemeData(
        // At least 48x48, so buttons are easy to tap.
        style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
    );
  }
}