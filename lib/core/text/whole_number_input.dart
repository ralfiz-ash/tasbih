import 'package:flutter/services.dart';

/// Allows only Western, Arabic and Persian digits.
List<TextInputFormatter> wholeNumberInput({required int maxDigits}) => [
  FilteringTextInputFormatter.allow(RegExp('[0-9\u0660-\u0669\u06F0-\u06F9]')),
  LengthLimitingTextInputFormatter(maxDigits),
];
