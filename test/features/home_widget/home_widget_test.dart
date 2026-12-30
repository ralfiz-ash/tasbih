import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/presentation/counting/counting_screen.dart';
import 'package:tasbih/features/dhikr/presentation/home/dhikr_screen.dart';
import 'package:tasbih/features/home_widget/data/channel_home_widget_gateway.dart';
import 'package:tasbih/features/home_widget/domain/home_widget_repositories.dart';
import 'package:tasbih/features/home_widget/domain/widget_count.dart';
import 'package:tasbih/features/home_widget/home_widget_providers.dart';
import 'package:tasbih/features/khatm/khatm_providers.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/presentation/home/quran_screen.dart';
import 'package:tasbih/features/quran/presentation/reader/quran_reader_screen.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import '../../helpers/pump_app.dart';

/// Behaves like the native stores.
class FakeGateway implements HomeWidgetGateway {
  final waiting = <WidgetCount>[];
  final published = <Map<String, Object>>[];
  HomeWidgetLink? link;
  bool failNextPublish = false;
  void Function()? onCount;
  void Function()? onLink;

  void tap(int counterId, {LocalDate? date, int count = 1, String? id}) =>
      waiting.add(
        WidgetCount(
          id: id ?? 'id${waiting.length}-${published.length}',
          counterId: counterId,
          date: date ?? testToday,
          count: count,
        ),
      );

  @override
  Future<List<WidgetCount>> takeCounts() async => [...waiting];

  @override
  Future<void> publish(
    Map<String, Object> snapshot, {
    required Iterable<WidgetCount> applied,
  }) async {
    if (failNextPublish) {
      failNextPublish = false;
      throw PlatformException(code: 'test');
    }
    final ids = {for (final count in applied) count.id};
    waiting.removeWhere((count) => ids.contains(count.id));
    published.add(snapshot);
  }

  @override
  Future<HomeWidgetLink?> takeLink() async {
    final taken = link;
    link = null;
    return taken;
  }

  @override
  void listen({void Function()? onCount, void Function()? onLink}) {
    this.onCount = onCount;
    this.onLink = onLink;
  }

  Map<String, Object?> get last =>
      jsonDecode(jsonEncode(published.last)) as Map<String, Object?>;

  List<Map<String, Object?>> get counters =>
      (last['counters']! as List<Object?>).cast();
}

void main() {
  late FakeGateway gateway;

  setUp(() => gateway = FakeGateway());

  Future<ProviderContainer> start(
    WidgetTester tester, {
    String? userName = 'Ashiq',
    Future<void> Function(ProviderContainer container)? prepare,
  }) => pumpApp(
    tester,
    userName: userName,
    overrides: [homeWidgetGatewayProvider.overrideWithValue(gateway)],
    prepare: prepare,
  );

  Future<void> resume(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
  }

  Future<(int, int)> counts(ProviderContainer container, int id) async {
    final all = await container
        .read(dhikrCounterRepositoryProvider)
        .getOverviews(testToday);
    final one = all.singleWhere((o) => o.counter.id == id);
    return (one.counter.totalCount, one.todayCount);
  }

  group('recording', () {
    late ProviderContainer container;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      container = createContainer();
    });

    WidgetCount count(String id, int counterId, int amount, [int day = 0]) =>
        WidgetCount(
          id: id,
          counterId: counterId,
          date: testToday.addDays(day),
          count: amount,
        );

    test('counts on the day of the tap, once per id', () async {
      final id = await addCounter(container, total: 5);
      final repository = container.read(widgetCountRepositoryProvider);
      final first = [count('a', id, 3), count('b', id, 4, -1)];
      await repository.apply(first);
      expect(await counts(container, id), (12, 8));

      // Handed over again, with one more made meanwhile.
      await repository.apply([...first, count('c', id, 1)]);
      expect(await counts(container, id), (13, 9));
      await repository.apply([...first, count('c', id, 1)]);
      expect(await counts(container, id), (13, 9));
    });

    test('drops the counts of a deleted dhikr and keeps the others', () async {
      final gone = await addCounter(container, name: 'Gone');
      final id = await addCounter(container);
      await container.read(dhikrCounterRepositoryProvider).delete(gone);
      await container.read(widgetCountRepositoryProvider).apply([
        count('a', gone, 2),
        count('b', id, 2),
      ]);
      expect(await counts(container, id), (2, 2));
    });

    test('goes beyond a goal, like counting in the app', () async {
      final id = await addCounter(container, dailyLimit: 3, total: 2);
      await container.read(widgetCountRepositoryProvider).apply([
        count('a', id, 5),
      ]);
      expect(await counts(container, id), (7, 7));
    });
  });

  testWidgets('records waiting counts at start and on resume', (tester) async {
    late int id;
    final container = await start(
      tester,
      prepare: (c) async {
        id = await addCounter(c, total: 10, dailyLimit: 33);
        gateway.tap(id, count: 3);
      },
    );
    expect(await counts(container, id), (13, 13));
    expect(gateway.waiting, isEmpty);
    expect(gateway.counters.single, containsPair('total', 13));
    expect(gateway.counters.single, containsPair('goal', 33));

    gateway.tap(id);
    await resume(tester);
    expect(await counts(container, id), (14, 14));
    expect(gateway.counters.single, containsPair('today', 14));
  });

  testWidgets('a failure after recording does not count twice', (tester) async {
    late int id;
    gateway.failNextPublish = true;
    final container = await start(
      tester,
      prepare: (c) async {
        id = await addCounter(c);
        gateway.tap(id, count: 7);
      },
    );
    await tester.pump(const Duration(seconds: 3));
    await resume(tester);
    expect(await counts(container, id), (7, 7));
    expect(gateway.waiting, isEmpty);
  });

  testWidgets('counts made while the app is visible are recorded', (
    tester,
  ) async {
    late int id;
    final container = await start(
      tester,
      prepare: (c) async => id = await addCounter(c),
    );
    gateway.tap(id);
    gateway.onCount!();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(await counts(container, id), (1, 1));
  });

  testWidgets('fast counting updates the widgets once, and when leaving', (
    tester,
  ) async {
    late int id;
    final container = await start(
      tester,
      prepare: (c) async => id = await addCounter(c),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    final before = gateway.published.length;

    final repository = container.read(dhikrCounterRepositoryProvider);
    for (var i = 0; i < 20; i++) {
      await repository.recordCount(counterId: id, date: testToday);
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(gateway.published.length, before);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(gateway.published.length, before + 1);
    expect(gateway.counters.single, containsPair('total', 20));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  });

  testWidgets('publishes what the widgets show, without the user name', (
    tester,
  ) async {
    await start(
      tester,
      prepare: (c) async {
        await addCounter(c, arabicText: 'أستغفر الله', total: 12345678);
        // Started but never used, so not listed in the app either.
        await addCounter(c, name: '');
        await c
            .read(readingPositionRepositoryProvider)
            .save(const AyahRef(2, 255));
        await c
            .read(khatmJourneyRepositoryProvider)
            .create(
              title: 'Ramadan',
              startDate: testToday,
              targetDate: testToday.addDays(29),
            );
        await c
            .read(appSettingsRepositoryProvider)
            .setAppearance(AppAppearance.dark);
      },
    );
    expect(gateway.last['date'], '2026-12-28');
    expect(gateway.last['language'], 'en');
    expect(gateway.last['appearance'], 'dark');
    final counter = gateway.counters.single;
    expect(counter['arabic'], 'أستغفر الله');
    expect(counter['total'], 12345678);
    expect(counter, isNot(contains('goal')));
    expect(gateway.last['reading'], {
      'title': 'Continue reading',
      'place': 'Al-Baqara 255',
      'detail': 'Page 42 · Juz 3',
      'khatm': {'title': 'Ramadan', 'percent': 0, 'label': '0% read'},
    });
    expect(jsonEncode(gateway.last), isNot(contains('Ashiq')));
  });

  testWidgets('uses the language of the app', (tester) async {
    final container = await start(
      tester,
      prepare: (c) =>
          c.read(readingPositionRepositoryProvider).save(const AyahRef(2, 255)),
    );
    await container.read(appSettingsRepositoryProvider).setLanguage('ar');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(gateway.last['language'], 'ar');
    expect(
      (gateway.last['reading']! as Map<String, Object?>)['place'],
      'البقرة ٢٥٥',
    );
  });

  testWidgets('opens the dhikr of a widget, with the way back', (tester) async {
    late int id;
    await start(
      tester,
      prepare: (c) async {
        id = await addCounter(c);
        gateway.link = DhikrWidgetLink(id);
      },
    );
    expect(find.byType(CountingScreen), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(DhikrScreen), findsOneWidget);

    // While the app is running.
    gateway.link = const QuranWidgetLink();
    gateway.onLink!();
    await tester.pumpAndSettle();
    await finishDatabaseWork(tester);
    expect(find.byType(QuranReaderScreen), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(QuranScreen), findsOneWidget);
  });

  test('accepts only known links', () {
    expect(HomeWidgetLink.tryParse('dhikr/12'), isA<DhikrWidgetLink>());
    expect(HomeWidgetLink.tryParse('quran'), isA<QuranWidgetLink>());
    expect(HomeWidgetLink.tryParse('app'), isA<AppWidgetLink>());
    for (final text in [null, '', 'dhikr/', 'dhikr/1/edit', '/settings']) {
      expect(HomeWidgetLink.tryParse(text), isNull, reason: '$text');
    }
  });

  test('the platform channel passes counts and snapshots as JSON', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const channel = MethodChannel('com.ashiq.tasbih/home_widget');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method == 'takeCounts'
          ? '[{"id":"x","counterId":4,"date":"2026-12-28","count":9}]'
          : null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    const gateway = ChannelHomeWidgetGateway();
    final count = (await gateway.takeCounts()).single;
    expect((count.id, count.counterId, count.count), ('x', 4, 9));
    expect(count.date, testToday);
    await gateway.publish({'date': '2026-12-28'}, applied: [count]);
    expect(calls.last.arguments, {
      'snapshot': '{"date":"2026-12-28"}',
      'applied': ['x'],
    });
  });

  test('does nothing on a platform without widgets', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const gateway = ChannelHomeWidgetGateway();
    expect(await gateway.takeCounts(), isEmpty);
    expect(await gateway.takeLink(), isNull);
    await gateway.publish(const {}, applied: const []);
  });
}
