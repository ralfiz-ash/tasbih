import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_dimensions.dart';

/// Builds the light and dark themes from one shared definition.
abstract final class AppTheme {
  static const _seed = Color(0xFF6B4EE0);

  static final ThemeData light = _build(
    ColorScheme.fromSeed(seedColor: _seed).copyWith(
      primary: _seed,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: const Color(0xFF15131A),
      onSurfaceVariant: const Color(0xFF686570),
    ),
    background: const Color(0xFFF4F4F7),
    colors: AppColors.light,
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    ).copyWith(
      // Neutral greys in clear steps, so cards stand out and violet and gold
      // remain accents.
      primary: const Color(0xFFA08BFF),
      onPrimary: const Color(0xFF150C28),
      primaryContainer: const Color(0xFF33295C),
      onPrimaryContainer: const Color(0xFFE3DCFF),
      secondaryContainer: const Color(0xFF33295C),
      onSecondaryContainer: const Color(0xFFE3DCFF),
      surface: const Color(0xFF1D1C23),
      onSurface: const Color(0xFFF2F1F5),
      onSurfaceVariant: const Color(0xFFABA8B5),
      surfaceContainerLowest: const Color(0xFF0E0D12),
      surfaceContainerLow: const Color(0xFF1D1C23),
      surfaceContainer: const Color(0xFF222129),
      surfaceContainerHigh: const Color(0xFF292831),
      surfaceContainerHighest: const Color(0xFF32303B),
      outline: const Color(0xFF6B6876),
      outlineVariant: const Color(0xFF35333E),
    ),
    background: const Color(0xFF0E0D12),
    colors: AppColors.dark,
  );

  static ThemeData _build(
    ColorScheme scheme, {
    required Color background,
    required AppColors colors,
  }) {
    final base = ThemeData(colorScheme: scheme);

    return base.copyWith(
      scaffoldBackgroundColor: background,
      extensions: [colors],
      appBarTheme: AppBarThemeData(
        backgroundColor: background,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        // Sizes are explicit because ThemeData's text styles have none until
        // Theme.of localizes them.
        titleTextStyle: base.textTheme.headlineSmall?.copyWith(
          fontSize: 24,
          color: scheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceM,
          vertical: 10,
        ),
        border: _inputBorder(Colors.transparent),
        enabledBorder: _inputBorder(Colors.transparent),
        focusedBorder: _inputBorder(scheme.primary),
        errorBorder: _inputBorder(scheme.error),
        focusedErrorBorder: _inputBorder(scheme.error),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(64, 52)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          side: BorderSide(color: scheme.outlineVariant, width: 1.5),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: scheme.surface,
          foregroundColor: scheme.onSurface,
          selectedBackgroundColor: scheme.secondaryContainer,
          selectedForegroundColor: scheme.onSecondaryContainer,
          minimumSize: const Size(0, 48),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        shape: _rounded(AppDimensions.radiusCard),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusHero),
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.surface,
        shape: _rounded(AppDimensions.radiusField),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: _rounded(AppDimensions.radiusField),
      ),
    );
  }

  static ShapeBorder _rounded(double radius) =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));

  /// An underline keeps the floating label inside the filled area.
  static InputBorder _inputBorder(Color color) => UnderlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusField),
    borderSide: BorderSide(color: color, width: 2),
  );
}
