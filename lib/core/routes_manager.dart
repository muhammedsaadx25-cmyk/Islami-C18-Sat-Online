import 'package:flutter/cupertino.dart';
import 'package:quran_app/features/home/home_Screen.dart';
import 'package:quran_app/features/onBoarding/onBoardingScreen.dart';
import 'package:quran_app/features/sura_details/sura_details_screen.dart';

abstract class RoutesManager{

  static const String homeScreen = '/homeScreen';
  static const String suraDetailsScreen = '/suraDetailsScreen';
  static const String onBoardingScreen = "/onBoardingScreen";
 static  Map<String, WidgetBuilder> routes = {

   onBoardingScreen: (_) => OnBoardingScreen(),
    homeScreen : (_)=> HomeScreen(),
   suraDetailsScreen : (_)=> SuraDetailsScreen()
  };
}