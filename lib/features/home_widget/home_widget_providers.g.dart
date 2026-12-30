// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_widget_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeWidgetGateway)
final homeWidgetGatewayProvider = HomeWidgetGatewayProvider._();

final class HomeWidgetGatewayProvider
    extends
        $FunctionalProvider<
          HomeWidgetGateway,
          HomeWidgetGateway,
          HomeWidgetGateway
        >
    with $Provider<HomeWidgetGateway> {
  HomeWidgetGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeWidgetGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeWidgetGatewayHash();

  @$internal
  @override
  $ProviderElement<HomeWidgetGateway> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HomeWidgetGateway create(Ref ref) {
    return homeWidgetGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeWidgetGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeWidgetGateway>(value),
    );
  }
}

String _$homeWidgetGatewayHash() => r'14ed00173b18ed920da51e9c4a6ec74feea614ff';

@ProviderFor(widgetCountRepository)
final widgetCountRepositoryProvider = WidgetCountRepositoryProvider._();

final class WidgetCountRepositoryProvider
    extends
        $FunctionalProvider<
          WidgetCountRepository,
          WidgetCountRepository,
          WidgetCountRepository
        >
    with $Provider<WidgetCountRepository> {
  WidgetCountRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'widgetCountRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$widgetCountRepositoryHash();

  @$internal
  @override
  $ProviderElement<WidgetCountRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WidgetCountRepository create(Ref ref) {
    return widgetCountRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WidgetCountRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WidgetCountRepository>(value),
    );
  }
}

String _$widgetCountRepositoryHash() =>
    r'5bcb4bebcf27bfb0c067f60ad35c26b1142f3e3b';
