import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'clock.dart';
import 'local_date.dart';

part 'current_date_provider.g.dart';

/// Today on the user's calendar, updated while something listens to it.
///
/// It refreshes when the app returns to the foreground, which covers time zone
/// and clock changes, and once at the next local midnight, for users who are
/// counting as the day changes. It does not poll.
@riverpod
class CurrentDate extends _$CurrentDate {
  Timer? _midnight;

  @override
  LocalDate build() {
    final lifecycle = AppLifecycleListener(onResume: _refresh);
    ref.onDispose(() {
      lifecycle.dispose();
      _midnight?.cancel();
    });
    return _readAndSchedule();
  }

  void _refresh() => state = _readAndSchedule();

  LocalDate _readAndSchedule() {
    final now = ref.read(clockProvider)();
    final local = now.toLocal();
    // Building the date, instead of adding 24 hours, is correct on days when
    // daylight saving changes.
    final midnight = DateTime(local.year, local.month, local.day + 1);
    _midnight?.cancel();
    _midnight = Timer(midnight.difference(now), _refresh);
    return LocalDate.fromDateTime(now);
  }
}
