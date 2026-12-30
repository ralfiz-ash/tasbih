import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/preferences/app_preferences_provider.dart';
import '../dhikr/dhikr_providers.dart';
import 'data/channel_home_widget_gateway.dart';
import 'data/drift_widget_count_repository.dart';
import 'domain/home_widget_repositories.dart';

part 'home_widget_providers.g.dart';

@Riverpod(keepAlive: true)
HomeWidgetGateway homeWidgetGateway(Ref ref) =>
    const ChannelHomeWidgetGateway();

@Riverpod(keepAlive: true)
WidgetCountRepository widgetCountRepository(Ref ref) =>
    DriftWidgetCountRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(dhikrCounterRepositoryProvider),
      ref.watch(appPreferencesRepositoryProvider),
    );
