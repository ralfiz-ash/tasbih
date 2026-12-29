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
      surface: const Color(0xFF1D162B),
      onSurface: const Color(0xFFF3F0F8),
      onSurfaceVariant: const Color(0xFFB5AEC3),
    ),
    background: const Color(0xFF110C1B),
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
      dialogTheme: DialogThemeData(backgroundColor: scheme.surface),
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: scheme.surface),
      popupMenuTheme: PopupMenuThemeData(color: scheme.surface),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// An underline keeps the floating label inside the filled area.
  static InputBorder _inputBorder(Color color) => UnderlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusField),
    borderSide: BorderSide(color: color, width: 2),
  );
}
