// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(quranContentRepository)
final quranContentRepositoryProvider = QuranContentRepositoryProvider._();

final class QuranContentRepositoryProvider
    extends
        $FunctionalProvider<
          QuranContentRepository,
          QuranContentRepository,
          QuranContentRepository
        >
    with $Provider<QuranContentRepository> {
  QuranContentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranContentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranContentRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuranContentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuranContentRepository create(Ref ref) {
    return quranContentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuranContentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuranContentRepository>(value),
    );
  }
}

String _$quranContentRepositoryHash() =>
    r'16ac8a926e760f38f4d6b166053af9fbc6ea21d4';

/// Loaded once, when the Quran is first needed.

@ProviderFor(quranContent)
final quranContentProvider = QuranContentProvider._();

/// Loaded once, when the Quran is first needed.

final class QuranContentProvider
    extends
        $FunctionalProvider<
          AsyncValue<QuranContent>,
          QuranContent,
          FutureOr<QuranContent>
        >
    with $FutureModifier<QuranContent>, $FutureProvider<QuranContent> {
  /// Loaded once, when the Quran is first needed.
  QuranContentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranContentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranContentHash();

  @$internal
  @override
  $FutureProviderElement<QuranContent> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<QuranContent> create(Ref ref) {
    return quranContent(ref);
  }
}

String _$quranContentHash() => r'92dff0d55d4c57203e0689d53fa7fb48f8da92f2';

@ProviderFor(quranBookmarkRepository)
final quranBookmarkRepositoryProvider = QuranBookmarkRepositoryProvider._();

final class QuranBookmarkRepositoryProvider
    extends
        $FunctionalProvider<
          QuranBookmarkRepository,
          QuranBookmarkRepository,
          QuranBookmarkRepository
        >
    with $Provider<QuranBookmarkRepository> {
  QuranBookmarkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranBookmarkRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranBookmarkRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuranBookmarkRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuranBookmarkRepository create(Ref ref) {
    return quranBookmarkRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuranBookmarkRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuranBookmarkRepository>(value),
    );
  }
}

String _$quranBookmarkRepositoryHash() =>
    r'401ed20de5f013e242556c3adb2fdd615c169fcd';

@ProviderFor(readingPositionRepository)
final readingPositionRepositoryProvider = ReadingPositionRepositoryProvider._();

final class ReadingPositionRepositoryProvider
    extends
        $FunctionalProvider<
          ReadingPositionRepository,
          ReadingPositionRepository,
          ReadingPositionRepository
        >
    with $Provider<ReadingPositionRepository> {
  ReadingPositionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readingPositionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readingPositionRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReadingPositionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReadingPositionRepository create(Ref ref) {
    return readingPositionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadingPositionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadingPositionRepository>(value),
    );
  }
}

String _$readingPositionRepositoryHash() =>
    r'5218b6f65465039c6752bc3301b6ab5a5dbd468f';

@ProviderFor(quranTextSizeRepository)
final quranTextSizeRepositoryProvider = QuranTextSizeRepositoryProvider._();

final class QuranTextSizeRepositoryProvider
    extends
        $FunctionalProvider<
          QuranTextSizeRepository,
          QuranTextSizeRepository,
          QuranTextSizeRepository
        >
    with $Provider<QuranTextSizeRepository> {
  QuranTextSizeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranTextSizeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranTextSizeRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuranTextSizeRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuranTextSizeRepository create(Ref ref) {
    return quranTextSizeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuranTextSizeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuranTextSizeRepository>(value),
    );
  }
}

String _$quranTextSizeRepositoryHash() =>
    r'a4bb4eef2d2a994a71a4072bd7282c16b78fd930';

@ProviderFor(quranTextSize)
final quranTextSizeProvider = QuranTextSizeProvider._();

final class QuranTextSizeProvider
    extends
        $FunctionalProvider<
          AsyncValue<QuranTextSize>,
          QuranTextSize,
          Stream<QuranTextSize>
        >
    with $FutureModifier<QuranTextSize>, $StreamProvider<QuranTextSize> {
  QuranTextSizeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranTextSizeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranTextSizeHash();

  @$internal
  @override
  $StreamProviderElement<QuranTextSize> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<QuranTextSize> create(Ref ref) {
    return quranTextSize(ref);
  }
}

String _$quranTextSizeHash() => r'146079af8a6d47f176a8e411512d200aa95238b8';

@ProviderFor(quranBookmarks)
final quranBookmarksProvider = QuranBookmarksProvider._();

final class QuranBookmarksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AyahRef>>,
          List<AyahRef>,
          Stream<List<AyahRef>>
        >
    with $FutureModifier<List<AyahRef>>, $StreamProvider<List<AyahRef>> {
  QuranBookmarksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quranBookmarksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quranBookmarksHash();

  @$internal
  @override
  $StreamProviderElement<List<AyahRef>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<AyahRef>> create(Ref ref) {
    return quranBookmarks(ref);
  }
}

String _$quranBookmarksHash() => r'98f79f711fcf5338d39df93dc33a9de3f567637b';

/// Null before the first reading.

@ProviderFor(lastRead)
final lastReadProvider = LastReadProvider._();

/// Null before the first reading.

final class LastReadProvider
    extends
        $FunctionalProvider<AsyncValue<AyahRef?>, AyahRef?, Stream<AyahRef?>>
    with $FutureModifier<AyahRef?>, $StreamProvider<AyahRef?> {
  /// Null before the first reading.
  LastReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lastReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lastReadHash();

  @$internal
  @override
  $StreamProviderElement<AyahRef?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AyahRef?> create(Ref ref) {
    return lastRead(ref);
  }
}

String _$lastReadHash() => r'973865115c35fe1cb3e96061161d572ca4a9f240';
