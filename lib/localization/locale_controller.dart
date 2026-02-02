import 'package:flutter/material.dart';

class LocaleController {
  static final ValueNotifier<Locale> localeNotifier =
      ValueNotifier<Locale>(const Locale('ar'));

  static void toggle() {
    final current = localeNotifier.value.languageCode;
    localeNotifier.value =
        current == 'ar' ? const Locale('en') : const Locale('ar');
  }
}