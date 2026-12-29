import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/device/screen_awake.dart';
import '../../domain/auto_count_setup.dart';
import 'counting_controller.dart';

part 'auto_counter.g.dart';

typedef AutoCounterState = ({
  bool running,

  /// The latest pace, offered again the next time.
  AutoCountSetup? setup,
});

/// Counts at a fixed pace while the counting screen is open.
@riverpod
class AutoCounter extends _$AutoCounter {
  late SetScreenAwake _setScreenAwake;
  Timer? _timer;

  @override
  AutoCounterState build(int counterId) {
    _setScreenAwake = ref.watch(setScreenAwakeProvider);
    // Nobody recites along while the app is out of sight.
    final lifecycle = AppLifecycleListener(onHide: stop);
    ref.onDispose(() {
      lifecycle.dispose();
      _cancel();
    });
    return (running: false, setup: null);
  }

  void start(AutoCountSetup setup) {
    _timer?.cancel();
    _timer = Timer.periodic(setup.delay, (_) => _count());
    // Without touches the phone would lock itself and end the counting.
    unawaited(_setScreenAwake(awake: true));
    state = (running: true, setup: setup);
  }

  void stop() {
    if (!state.running) return;
    _cancel();
    state = (running: false, setup: state.setup);
  }

  void _cancel() {
    if (_timer == null) return;
    _timer?.cancel();
    _timer = null;
    unawaited(_setScreenAwake(awake: false));
  }

  Future<void> _count() async {
    unawaited(HapticFeedback.lightImpact());
    final saved = await ref
        .read(countingControllerProvider(counterId).notifier)
        .count();
    if (!saved && ref.mounted) stop();
  }
}
