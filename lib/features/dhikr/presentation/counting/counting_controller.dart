import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/time/clock.dart';
import '../../dhikr_providers.dart';
import '../../domain/counting_session.dart';
import '../../domain/goal_progress.dart';

part 'counting_controller.g.dart';

enum CountingNotice {
  dailyReached,
  overallReached,
  bothReached,
  resetDone,
  failed,
}

class CountingState {
  const CountingState({this.canUndo = false, this.notice});

  final bool canUndo;

  /// A message shown for a short time.
  final CountingNotice? notice;

  @override
  bool operator ==(Object other) =>
      other is CountingState &&
      other.canUndo == canUndo &&
      other.notice == notice;

  @override
  int get hashCode => Object.hash(canUndo, notice);
}

/// Runs the counting session of the open counting screen.
///
/// The counts themselves come from the database streams, so the screen always
/// shows what was saved.
@riverpod
class CountingController extends _$CountingController {
  static const _noticeDuration = Duration(seconds: 4);

  late CountingSession _session;
  Timer? _noticeTimer;

  @override
  CountingState build(int counterId) {
    final session = _session = CountingSession(
      counterId: counterId,
      counters: ref.watch(dhikrCounterRepositoryProvider),
      dailyRecords: ref.watch(dhikrDailyRecordRepositoryProvider),
      sessions: ref.watch(dhikrSessionRepositoryProvider),
      clock: ref.watch(clockProvider),
    );
    ref.onDispose(() {
      _noticeTimer?.cancel();
      // Nobody is left to tell about a failure. An unfinished session is
      // continued or ended the next time this counter is used.
      session.close().ignore();
    });
    return const CountingState();
  }

  /// Returns whether the count was saved.
  Future<bool> count() => _run(() async {
    final reached = await _session.count();
    if (reached.length == 2) return CountingNotice.bothReached;
    return switch (reached.firstOrNull) {
      DhikrGoal.daily => CountingNotice.dailyReached,
      DhikrGoal.overall => CountingNotice.overallReached,
      null => null,
    };
  });

  Future<bool> undo() => _run(() async {
    await _session.undo();
    // The message may no longer be true.
    _setNotice(null);
    return null;
  });

  Future<bool> reset() => _run(() async {
    await _session.reset();
    return CountingNotice.resetDone;
  });

  Future<bool> _run(Future<CountingNotice?> Function() action) async {
    CountingNotice? notice;
    var succeeded = true;
    try {
      notice = await action();
    } on StorageException {
      notice = CountingNotice.failed;
      succeeded = false;
    }
    if (!ref.mounted) return succeeded;
    _setNotice(notice ?? state.notice, restart: notice != null);
    return succeeded;
  }

  void _setNotice(CountingNotice? notice, {bool restart = true}) {
    if (restart) _noticeTimer?.cancel();
    if (restart && notice != null) {
      _noticeTimer = Timer(_noticeDuration, () => _setNotice(null));
    }
    state = CountingState(canUndo: _session.canUndo, notice: notice);
  }
}
