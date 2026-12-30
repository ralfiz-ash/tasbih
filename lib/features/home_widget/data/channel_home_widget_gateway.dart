import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../core/time/local_date.dart';
import '../domain/home_widget_repositories.dart';
import '../domain/widget_count.dart';

/// Implemented by `HomeWidgetChannel.kt` and `HomeWidgetChannel.swift`.
class ChannelHomeWidgetGateway implements HomeWidgetGateway {
  const ChannelHomeWidgetGateway();

  static const _channel = MethodChannel('com.ashiq.tasbih/home_widget');

  @override
  Future<List<WidgetCount>> takeCounts() async {
    final json = await _invoke<String>('takeCounts');
    if (json == null) return const [];
    return [
      for (final count in jsonDecode(json) as List<Object?>)
        if (count
            case {
              'id': final String id,
              'counterId': final int counterId,
              'date': final String date,
              'count': final int count,
            }
            when count > 0)
          WidgetCount(
            id: id,
            counterId: counterId,
            date: LocalDate.parse(date),
            count: count,
          ),
    ];
  }

  @override
  Future<void> publish(
    Map<String, Object> snapshot, {
    required Iterable<WidgetCount> applied,
  }) => _invoke<void>('publish', {
    'snapshot': jsonEncode(snapshot),
    'applied': [for (final count in applied) count.id],
  });

  @override
  Future<HomeWidgetLink?> takeLink() async =>
      HomeWidgetLink.tryParse(await _invoke<String>('takeLink'));

  @override
  void listen({void Function()? onCount, void Function()? onLink}) {
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'counted':
          onCount?.call();
        case 'opened':
          onLink?.call();
      }
    });
  }

  Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    }
  }
}
