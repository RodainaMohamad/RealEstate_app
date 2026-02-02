import 'package:eqarat/localization/app_localizations.dart';
import 'package:eqarat/localization/locale_controller.dart';
import 'package:eqarat/presentation/screens/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
    return ValueListenableBuilder<Locale>(
      valueListenable: LocaleController.localeNotifier,
      builder: (context, locale, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Real Estate App',
          locale: locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            primaryColor: Colors.blue,
            scaffoldBackgroundColor: Colors.white,
            // fontFamily: 'Cairo',
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}
