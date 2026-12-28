import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/app_database.dart';
import '../time/clock.dart';
import 'app_preferences_repository.dart';
import 'drift_app_preferences_repository.dart';

part 'app_preferences_provider.g.dart';

@Riverpod(keepAlive: true)
AppPreferencesRepository appPreferencesRepository(Ref ref) =>
    DriftAppPreferencesRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );
