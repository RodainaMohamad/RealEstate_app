import 'package:eqarat/presentation/screens/categoryScreen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const CategoryScreen());
      default:
        return null;
    }
  }
}