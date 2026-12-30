import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'data/tanzil_quran_content_repository.dart';

/// Adds the Quran text and its font to the app's licence page.
void registerQuranLicenses() => LicenseRegistry.addLicense(() async* {
  final content = await TanzilQuranContentRepository(rootBundle).load();
  yield LicenseEntryWithLineBreaks([
    content.edition.name,
  ], content.edition.notice);
  yield LicenseEntryWithLineBreaks([
    'Amiri Quran',
  ], await rootBundle.loadString('assets/fonts/AmiriQuran-OFL.txt'));
});
