import 'package:flutter/material.dart';

final ValueNotifier<bool> isArabicNotifier = ValueNotifier(true);

void toggleLanguage() {
  isArabicNotifier.value = !isArabicNotifier.value;
}
