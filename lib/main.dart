import 'package:flutter/material.dart';
import 'package:quran_app/config/theme_manager/theme_manager.dart';
import 'package:quran_app/core/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  bool seenOnboarding = prefs.getBool("seenOnboarding") ?? false;

  runApp(Islami(seenOnboarding));
}

class Islami extends StatelessWidget {
  final bool seenOnboarding;
  Islami(this.seenOnboarding, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeManager.light,
      darkTheme: ThemeManager.dark,
themeMode: ThemeMode.light,
      routes: RoutesManager.routes,

      initialRoute: seenOnboarding
          ? "/homeScreen"
          : "/onboarding",
    );
  }
}
