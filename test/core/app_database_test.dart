import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/database/app_database.dart';

void main() {
  test('opens with foreign keys enabled', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    final row = await database.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.read<int>('foreign_keys'), 1);
  });
}
