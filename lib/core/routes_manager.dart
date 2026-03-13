import 'package:flutter/cupertino.dart';
import 'package:quran_app/features/home/home_Screen.dart';
import 'package:quran_app/features/onboarding/onboarding.dart';
import 'package:quran_app/features/sura_details/sura_details_screen.dart';

abstract class RoutesManager{
  static const String onboarding = '/onboarding';
  static const String homeScreen = '/homeScreen';
  static const String suraDetailsScreen = '/suraDetailsScreen';
 static  Map<String, WidgetBuilder> routes = {

   onboarding : (_)=> Onboarding(),
   homeScreen : (_)=> HomeScreen(),
   suraDetailsScreen : (_)=> SuraDetailsScreen()
  };
}