import 'package:material_ui/material_ui.dart';

/// Brand colours that have no equivalent role in [ColorScheme].
///
/// Taken from the supplied design references: the deep aubergine header, the
/// gold progress ring and the segmented sky-blue gauge.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.hero,
    required this.onHero,
    required this.progressStart,
    required this.progressEnd,
    required this.gauge,
    required this.track,
  });

  static const light = AppColors(
    hero: Color(0xFF1A1128),
    onHero: Color(0xFFFFFFFF),
    progressStart: Color(0xFFF9CF3A),
    progressEnd: Color(0xFFEB8F1E),
    gauge: Color(0xFF9BD2F2),
    track: Color(0xFFECEDF1),
  );

  static const dark = AppColors(
    hero: Color(0xFF241A38),
    onHero: Color(0xFFFFFFFF),
    progressStart: Color(0xFFF9CF3A),
    progressEnd: Color(0xFFEB8F1E),
    gauge: Color(0xFF7CC0E6),
    track: Color(0xFF332A47),
  );

  /// Background and foreground of prominent header areas.
  final Color hero;
  final Color onHero;

  /// Gradient of circular progress indicators.
  final Color progressStart;
  final Color progressEnd;

  /// Filled segments of the arc gauge.
  final Color gauge;

  /// Unfilled part of progress rings and gauges.
  final Color track;

  @override
  AppColors copyWith({
    Color? hero,
    Color? onHero,
    Color? progressStart,
    Color? progressEnd,
    Color? gauge,
    Color? track,
  }) {
    return AppColors(
      hero: hero ?? this.hero,
      onHero: onHero ?? this.onHero,
      progressStart: progressStart ?? this.progressStart,
      progressEnd: progressEnd ?? this.progressEnd,
      gauge: gauge ?? this.gauge,
      track: track ?? this.track,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      hero: Color.lerp(hero, other.hero, t)!,
      onHero: Color.lerp(onHero, other.onHero, t)!,
      progressStart: Color.lerp(progressStart, other.progressStart, t)!,
      progressEnd: Color.lerp(progressEnd, other.progressEnd, t)!,
      gauge: Color.lerp(gauge, other.gauge, t)!,
      track: Color.lerp(track, other.track, t)!,
    );
  }
}
