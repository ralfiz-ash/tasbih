import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/preferences/app_preferences_provider.dart';
import '../../core/time/clock.dart';
import 'data/drift_quran_bookmark_repository.dart';
import 'data/stored_quran_text_size_repository.dart';
import 'data/stored_reading_position_repository.dart';
import 'data/tanzil_quran_content_repository.dart';
import 'domain/ayah_ref.dart';
import 'domain/quran_content.dart';
import 'domain/quran_repositories.dart';
import 'domain/quran_text_size.dart';

part 'quran_providers.g.dart';

@Riverpod(keepAlive: true)
QuranContentRepository quranContentRepository(Ref ref) =>
    TanzilQuranContentRepository(rootBundle);

/// Loaded once, when the Quran is first needed.
@Riverpod(keepAlive: true)
Future<QuranContent> quranContent(Ref ref) =>
    ref.watch(quranContentRepositoryProvider).load();

@Riverpod(keepAlive: true)
QuranBookmarkRepository quranBookmarkRepository(Ref ref) =>
    DriftQuranBookmarkRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );

@Riverpod(keepAlive: true)
ReadingPositionRepository readingPositionRepository(Ref ref) =>
    StoredReadingPositionRepository(
      ref.watch(appPreferencesRepositoryProvider),
    );

@Riverpod(keepAlive: true)
QuranTextSizeRepository quranTextSizeRepository(Ref ref) =>
    StoredQuranTextSizeRepository(ref.watch(appPreferencesRepositoryProvider));

@riverpod
Stream<QuranTextSize> quranTextSize(Ref ref) =>
    ref.watch(quranTextSizeRepositoryProvider).watch();

@riverpod
Stream<List<AyahRef>> quranBookmarks(Ref ref) =>
    ref.watch(quranBookmarkRepositoryProvider).watchAll();

/// Null before the first reading.
@riverpod
Stream<AyahRef?> lastRead(Ref ref) =>
    ref.watch(readingPositionRepositoryProvider).watch();
