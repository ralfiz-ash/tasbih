import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

import '../../core/error/storage_exception.dart';
import '../../core/settings/app_settings_provider.dart';
import '../../core/time/current_date_provider.dart';
import '../../l10n/generated/app_localizations.dart';
import '../dhikr/dhikr_providers.dart';
import '../khatm/domain/khatm_journey.dart';
import '../khatm/domain/khatm_overview.dart';
import '../khatm/khatm_providers.dart';
import '../quran/domain/quran_content.dart';
import '../quran/quran_providers.dart';
import 'domain/home_widget_repositories.dart';
import 'home_widget_providers.dart';
import 'home_widget_snapshot.dart';

/// Keeps the home screen widgets and the database in step while the app runs.
///
/// Build it below a [ProviderScope] once the settings have loaded.
class HomeWidgetHost extends ConsumerStatefulWidget {
  const HomeWidgetHost({required this.onOpen, required this.child, super.key});

  /// Called when the app was opened from a widget.
  final void Function(HomeWidgetLink link) onOpen;
  final Widget child;

  @override
  ConsumerState<HomeWidgetHost> createState() => _HomeWidgetHostState();
}

class _HomeWidgetHostState extends ConsumerState<HomeWidgetHost> {
  /// Fast counting changes the database many times a second. The widgets are
  /// hidden behind the app meanwhile, so they are updated at this interval and
  /// when the app is left.
  static const _interval = Duration(seconds: 2);

  late final AppLifecycleListener _lifecycle;
  late final HomeWidgetGateway _gateway;
  late final StreamSubscription<void> _dhikr;
  Timer? _timer;
  Future<void>? _running;
  bool _runAgain = false;

  @override
  void initState() {
    super.initState();
    _gateway = ref.read(homeWidgetGatewayProvider)
      ..listen(onCount: _schedule, onLink: _openLink);
    _lifecycle = AppLifecycleListener(
      onResume: _syncNow,
      onInactive: () {
        if (_timer != null) _syncNow();
      },
    );
    // Every count changes its counter too, so this covers today's counts.
    _dhikr = ref
        .read(dhikrCounterRepositoryProvider)
        .watchAll()
        .listen(
          (_) => _schedule(),
          onError: (Object error) => debugPrint('No dhikr for widgets: $error'),
        );
    for (final source in <ProviderListenable<Object?>>[
      lastReadProvider,
      khatmJourneysProvider,
      khatmReadingsProvider,
      appSettingsProvider,
      currentDateProvider,
    ]) {
      ref.listenManual(source, (_, _) => _schedule());
    }
    _syncNow();
    WidgetsBinding.instance.addPostFrameCallback((_) => _openLink());
  }

  @override
  void dispose() {
    _gateway.listen();
    unawaited(_dhikr.cancel());
    _timer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _schedule() {
    if (mounted) _timer ??= Timer(_interval, _syncNow);
  }

  /// One run at a time: overlapping ones could publish an older state last.
  void _syncNow() {
    _timer?.cancel();
    _timer = null;
    if (_running != null) {
      _runAgain = true;
      return;
    }
    _running = _sync().whenComplete(() {
      _running = null;
      if (!_runAgain) return;
      _runAgain = false;
      if (mounted) _syncNow();
    });
  }

  Future<void> _sync() async {
    try {
      final counts = await _gateway.takeCounts();
      if (!mounted) return;
      await ref.read(widgetCountRepositoryProvider).apply(counts);
      if (!mounted) return;
      // Read after the counts were recorded, so the snapshot contains them.
      final snapshot = await _snapshot();
      if (snapshot == null) return;
      await _gateway.publish(snapshot, applied: counts);
    } on StorageException catch (error) {
      // Nothing is lost: the counts stay with the widgets until the next run.
      debugPrint('Could not update the home screen widgets: $error');
    } on PlatformException catch (error) {
      debugPrint('Could not update the home screen widgets: $error');
    }
  }

  /// Null when the app is closing.
  Future<Map<String, Object>?> _snapshot() async {
    final settings = ref.read(appSettingsProvider).value;
    if (settings == null) return null;
    final date = ref.read(currentDateProvider);
    final dhikr = await ref
        .read(dhikrCounterRepositoryProvider)
        .getOverviews(date);
    if (!mounted) return null;

    final lastRead = await _value(lastReadProvider.future);
    if (!mounted) return null;
    final journeys = await _value(khatmJourneysProvider.future);
    if (!mounted) return null;
    QuranContent? content;
    KhatmOverview? khatm;
    // Loading the Quran takes a moment, so it is left out when nothing needs it.
    if (lastRead != null ||
        journeys.any((j) => j.status == KhatmStatus.active)) {
      try {
        content = await ref.read(quranContentProvider.future);
        if (!mounted) return null;
        khatm = await _value(activeKhatmProvider.future);
        if (!mounted) return null;
      } on FormatException catch (error) {
        // The dhikr widgets must work even if the Quran files are damaged.
        debugPrint('No Quran for the home screen widgets: $error');
      }
    }

    final locale = settings.languageCode == null
        ? basicLocaleListResolution(
            WidgetsBinding.instance.platformDispatcher.locales,
            AppLocalizations.supportedLocales,
          )
        : Locale(settings.languageCode!);
    return homeWidgetSnapshot(
      date: date,
      l10n: lookupAppLocalizations(locale),
      appearance: settings.appearance,
      dhikr: dhikr,
      content: content,
      lastRead: lastRead,
      khatm: khatm,
    );
  }

  /// Reads a provider that would otherwise be disposed while it loads.
  Future<T> _value<T>(ProviderListenable<Future<T>> provider) async {
    final subscription = ref.listenManual(provider, (_, _) {});
    try {
      return await subscription.read();
    } finally {
      subscription.close();
    }
  }

  Future<void> _openLink() async {
    try {
      final link = await _gateway.takeLink();
      if (link != null && mounted) widget.onOpen(link);
    } on PlatformException catch (error) {
      debugPrint('Could not open the widget link: $error');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
