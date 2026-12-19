import 'package:material_ui/material_ui.dart';

enum AppPalette {
  classic(Color(0xFFF07E14), Color(0xFF4355B9)),
  ocean(Color(0xFF55C9E6), Color(0xFF00578B)),
  forest(Color(0xFF85CD98), Color(0xFF146449)),
  lavender(Color(0xFFC0A3ED), Color(0xFF7238A1)),
  coral(Color(0xFFFF918C), Color(0xFF9B244C));

  const AppPalette(this.header, this.seed);
  final Color header;
  final Color seed;

  ColorScheme scheme(Brightness brightness) =>
      ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
}

class WatchAppColors extends ThemeExtension<WatchAppColors> {
  const WatchAppColors(this.header);
  final Color header;
  @override
  WatchAppColors copyWith({Color? header}) =>
      WatchAppColors(header ?? this.header);
  @override
  WatchAppColors lerp(WatchAppColors? other, double t) =>
      WatchAppColors(Color.lerp(header, other?.header ?? header, t)!);
}

/// The app's stylesheet equivalent.
///
/// Change colors, typography, shapes and component defaults here to update the
/// appearance of every widget that uses the Material theme.
abstract final class AppTheme {
  static const double _cornerRadius = 12;
  static ThemeData get light => build(AppPalette.classic, Brightness.light);
  static ThemeData get dark => build(AppPalette.classic, Brightness.dark);

  static ThemeData build(AppPalette palette, Brightness brightness) {
    final colorScheme = palette.scheme(brightness);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_cornerRadius),
    );

    return ThemeData(
      useMaterial3: true,
      extensions: [WatchAppColors(palette.header)],
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_cornerRadius),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_cornerRadius),
        ),
      ),
      bottomAppBarTheme: BottomAppBarThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 3,
      ),
    );
  }
}
