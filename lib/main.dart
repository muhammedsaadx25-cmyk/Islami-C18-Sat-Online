import 'package:flutter/material.dart';
import 'package:quran_app/config/theme_manager/theme_manager.dart';
import 'package:quran_app/core/routes_manager.dart';

void main() {

  runApp(Islami());
}

class Islami extends StatelessWidget {
  const Islami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeManager.light,
      darkTheme: ThemeManager.dark,
themeMode: ThemeMode.light,
      routes: RoutesManager.routes,

      initialRoute: RoutesManager.homeScreen,
    );
  }
}
