import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/settings/app_settings_repository.dart';

import '../../helpers/pump_app.dart';

void main() {
  late AppSettingsRepository repository;

  setUp(() {
    final ProviderContainer container = createContainer();
    repository = container.read(appSettingsRepositoryProvider);
  });

  test('starts with defaults and no name', () async {
    final settings = await repository.watch().first;
    expect(settings.userName, isNull);
    expect(settings.appearance, AppAppearance.system);
    expect(settings.languageCode, isNull);
  });

  test('remembers the name, appearance and language', () async {
    await repository.setUserName('  Ashiq ');
    await repository.setAppearance(AppAppearance.dark);
    await repository.setLanguage('ar');

    var settings = await repository.watch().first;
    expect(settings.userName, 'Ashiq');
    expect(settings.appearance, AppAppearance.dark);
    expect(settings.languageCode, 'ar');

    await repository.setLanguage(null);
    settings = await repository.watch().first;
    expect(settings.languageCode, isNull);
    expect(settings.userName, 'Ashiq');
  });

  test('rejects a blank or overlong name', () async {
    for (final name in ['', '   ', 'a' * (AppSettings.maxNameLength + 1)]) {
      await expectLater(
        repository.setUserName(name),
        throwsA(isA<InvalidRecordException>()),
      );
    }
    expect((await repository.watch().first).userName, isNull);
  });

  test('remembers a valid default daily goal, at first 500', () async {
    Future<int> goal() async =>
        (await repository.watch().first).defaultDailyGoal;
    expect(await goal(), 500);
    await repository.setDefaultDailyGoal(1000);
    for (final invalid in [0, -1, AppSettings.maxDailyGoal + 1]) {
      await expectLater(
        repository.setDefaultDailyGoal(invalid),
        throwsA(isA<InvalidRecordException>()),
      );
    }
    expect(await goal(), 1000);
  });
}
