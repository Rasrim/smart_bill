import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color brand = Color(0xFF087F68);
  static const Color ink = Color(0xFF172B3A);

  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: brand,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF101A1B)
          : const Color(0xFFF5F8F7),
      fontFamily: 'GoogleSans',
      textTheme: ThemeData(brightness: brightness, useMaterial3: true).textTheme
          .apply(
            fontFamily: 'GoogleSans',
            bodyColor: isDark ? const Color(0xFFE8F1EF) : ink,
            displayColor: isDark ? const Color(0xFFE8F1EF) : ink,
          ),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark
            ? const Color(0xFF101A1B)
            : const Color(0xFFF5F8F7),
        foregroundColor: isDark ? Colors.white : ink,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1B292A) : Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isDark ? const Color(0xFF344647) : const Color(0xFFE2EAE7),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isDark ? const Color(0xFF344647) : const Color(0xFFE2EAE7),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: brand, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? const Color(0xFF172324) : Colors.white,
        indicatorColor: isDark
            ? const Color(0xFF254A42)
            : const Color(0xFFDDF4EC),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 11,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
