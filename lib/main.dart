import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'features/quran/quran_licenses.dart';

void main() {
  registerQuranLicenses();
  runApp(const ProviderScope(retry: neverRetry, child: TasbihApp()));
}
