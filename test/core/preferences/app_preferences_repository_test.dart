import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/preferences/drift_app_preferences_repository.dart';

import '../../helpers/test_database.dart';

void main() {
  test('preferences are saved, replaced, watched and removed', () async {
    final clock = TestClock();
    final preferences = DriftAppPreferencesRepository(
      openTestDatabase(),
      clock.call,
    );
    expect(await preferences.get('a'), isNull);

    await preferences.setAll({'a': '1', 'b': '2'});
    clock.advance(const Duration(minutes: 1));
    await preferences.setAll({'a': '3'});

    final a = await preferences.get('a');
    expect(a?.value, '3');
    expect(a?.updatedAt, clock.now);
    expect((await preferences.get('b'))?.value, '2');
    expect(
      (await preferences.watch({'a', 'missing'}).first).map((p) => p.key),
      ['a'],
    );

    await preferences.remove('a');
    expect(await preferences.get('a'), isNull);
  });
}
