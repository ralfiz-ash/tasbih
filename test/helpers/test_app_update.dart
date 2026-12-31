import 'package:tasbih/features/app_update/domain/app_update.dart';

/// A store with [update], or one that cannot be reached when [error] is set.
class TestAppUpdateRepository implements AppUpdateRepository {
  TestAppUpdateRepository({this.update, this.error, this.canStart = true});

  AppUpdate? update;
  Exception? error;
  bool canStart;
  int checks = 0;
  final started = <String>[];

  @override
  Future<AppUpdate?> check() async {
    checks++;
    if (error case final error?) throw error;
    return update;
  }

  @override
  Future<bool> start(AppUpdate update) async {
    started.add(update.id);
    return canStart;
  }
}

AppUpdate testUpdate([String id = '1.1.0']) =>
    AppUpdate(id: id, storeUrl: Uri.parse('https://example.com/$id'));
