import 'dart:io';

import 'package:tasbih/features/quran/data/tanzil_quran_content_repository.dart';
import 'package:tasbih/features/quran/domain/quran_content.dart';
import 'package:tasbih/features/quran/domain/quran_repositories.dart';

/// The content that is part of the app, read directly from its files because
/// widget tests cannot wait for the background isolate.
final testQuran = _load();

String readQuranFile(String asset) => File(asset).readAsStringSync();

QuranContent _load() => parseTanzil(
  text: readQuranFile(TanzilQuranContentRepository.textAsset),
  metadata: readQuranFile(TanzilQuranContentRepository.metadataAsset),
);

class TestQuranRepository implements QuranContentRepository {
  const TestQuranRepository();

  @override
  Future<QuranContent> load() async => testQuran;
}
