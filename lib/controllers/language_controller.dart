import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  // Use 'ar' as default, or load from storage if you have persistence
  var locale = const Locale('ar');

  void toggleLanguage() {
    if (Get.locale?.languageCode == 'ar') {
      locale = const Locale('en');
      Get.updateLocale(const Locale('en'));
    } else {
      locale = const Locale('ar');
      Get.updateLocale(const Locale('ar'));
    }
  }
}
