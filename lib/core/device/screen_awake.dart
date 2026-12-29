import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'screen_awake.g.dart';

/// Keeps the screen on, or lets it turn off again.
typedef SetScreenAwake = Future<void> Function({required bool awake});

const _channel = MethodChannel('com.ashiq.tasbih/screen');

@Riverpod(keepAlive: true)
SetScreenAwake setScreenAwake(Ref ref) => _setScreenAwake;

Future<void> _setScreenAwake({required bool awake}) async {
  try {
    await _channel.invokeMethod<void>('setAwake', awake);
  } on PlatformException catch (error) {
    // Only a convenience: the feature that asked for it works without it.
    debugPrint('Could not change the screen timeout: $error');
  } on MissingPluginException catch (error) {
    debugPrint('Could not change the screen timeout: $error');
  }
}
