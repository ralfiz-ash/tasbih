import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/time/clock.dart';
import 'data/drift_reminder_settings_repository.dart';
import 'domain/reminder_settings_repository.dart';

part 'settings_providers.g.dart';

@Riverpod(keepAlive: true)
ReminderSettingsRepository reminderSettingsRepository(Ref ref) =>
    DriftReminderSettingsRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );
