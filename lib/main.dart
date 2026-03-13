import 'package:flutter/material.dart';
import 'package:quran_app/config/theme_manager/theme_manager.dart';
import 'package:quran_app/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app/core/routes_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool isFirstOpened = await PrefsManager.isFirstOpened();

  print("===> is first opened: $isFirstOpened");
  runApp(Islami(isFirstOpen: isFirstOpened,));
}

class Islami extends StatefulWidget {
  const Islami({super.key, required this.isFirstOpen});
  final bool isFirstOpen;

  @override
  State<Islami> createState() => _IslamiState();
}

class _IslamiState extends State<Islami> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeManager.light,
      darkTheme: ThemeManager.dark,
      themeMode: ThemeMode.light,
      routes: RoutesManager.routes,

      initialRoute: widget.isFirstOpen
          ? RoutesManager.onBoardingScreen
          : RoutesManager.homeScreen,
    );
  }
}
