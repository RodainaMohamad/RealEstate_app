import 'package:eqarat/controllers/home_controller.dart';
import 'package:eqarat/controllers/language_controller.dart';
import 'package:eqarat/localization/app_localizations.dart';
import 'package:eqarat/presentation/screens/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

//task_5 :
// 1- redo the same app with mockup data and controllers architecture + ai + toggle eng/arabic<done👍>

// 2- 1st screen ux project female app: <done👍>
// login _ input data
// home screen _ show data ui + trackers with emojis
// method to calculate the period

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controllers
    final languageController = Get.put(LanguageController());
    Get.put(HomeController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Real Estate App',
      locale: languageController.locale,
      // translations: AppLocalizationsTranslations(), // Removed as we use delegates
      // Since existing app uses AppLocalizations delegate, we can keep using delegates
      // OR migrate to Get translations.
      // For now, let's keep using delegates with GetMaterialApp which supports them.
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Ensure locale updates trigger rebuilds if not using Get.updateLocale correctly with GetMaterialApp?
      // GetMaterialApp handles locale updates if we use Get.updateLocale.
      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// Adapting existing localization to GetX if needed, 
// but GetMaterialApp works with standard flutter localizations too.
// We just need to ensure LanguageController.toggleLanguage calls Get.updateLocale.