import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../preferences/app_preferences_provider.dart';
import 'app_settings.dart';
import 'app_settings_repository.dart';

part 'app_settings_provider.g.dart';

@Riverpod(keepAlive: true)
AppSettingsRepository appSettingsRepository(Ref ref) =>
    StoredAppSettingsRepository(ref.watch(appPreferencesRepositoryProvider));

@Riverpod(keepAlive: true)
Stream<AppSettings> appSettings(Ref ref) =>
    ref.watch(appSettingsRepositoryProvider).watch();
