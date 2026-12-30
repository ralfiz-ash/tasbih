import 'widget_count.dart';

/// The home screen widgets of the platform and the storage they can read.
///
/// Every call is safe on a platform without widgets, where it does nothing.
abstract interface class HomeWidgetGateway {
  /// The counts made on widgets that are not acknowledged yet. A repeated call
  /// returns the same ones again.
  Future<List<WidgetCount>> takeCounts();

  /// Replaces what the widgets show with [snapshot], which must be JSON, and forgets the counts in [applied], in one
  /// step. A widget therefore never shows a count twice or not at all.
  Future<void> publish(
    Map<String, Object> snapshot, {
    required Iterable<WidgetCount> applied,
  });

  /// The widget the app was opened from; null when it was opened otherwise.
  /// Each opening is reported once.
  Future<HomeWidgetLink?> takeLink();

  /// Calls [onCount] after a count on a widget, and [onLink] when a widget
  /// opened the app, while the app is running.
  void listen({void Function()? onCount, void Function()? onLink});
}

abstract interface class WidgetCountRepository {
  /// Records [counts] like counts made in the app, all in one transaction.
  ///
  /// Repeating a call changes nothing. Counts of a deleted dhikr are dropped.
  /// Reports failures as StorageException, and then nothing was recorded.
  Future<void> apply(List<WidgetCount> counts);
}

/// What a tap on a widget opens.
sealed class HomeWidgetLink {
  const HomeWidgetLink();

  /// Null for anything unknown: other apps can start this app too.
  static HomeWidgetLink? tryParse(String? text) {
    if (text == 'quran') return const QuranWidgetLink();
    if (text == 'app') return const AppWidgetLink();
    final id = _dhikr.firstMatch(text ?? '')?[1];
    return id == null ? null : DhikrWidgetLink(int.parse(id));
  }

  static final _dhikr = RegExp(r'^dhikr/(\d{1,15})$');
}

final class DhikrWidgetLink extends HomeWidgetLink {
  const DhikrWidgetLink(this.counterId);

  final int counterId;
}

final class QuranWidgetLink extends HomeWidgetLink {
  const QuranWidgetLink();
}

final class AppWidgetLink extends HomeWidgetLink {
  const AppWidgetLink();
}
