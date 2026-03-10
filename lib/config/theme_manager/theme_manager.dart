import 'package:flutter/material.dart';
import 'package:quran_app/core/colors_manager.dart';

class ThemeManager{
  static ThemeData light = ThemeData(
appBarTheme: AppBarTheme(
  backgroundColor: ColorsManager.black,
  foregroundColor: ColorsManager.gold,
  centerTitle: true,
  titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ColorsManager.gold)
),
    scaffoldBackgroundColor: ColorsManager.black,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorsManager.gold,
      selectedItemColor: ColorsManager.white,
      unselectedItemColor: ColorsManager.black,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      type: BottomNavigationBarType.fixed
    ),
    inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: ColorsManager.gold,
        labelStyle: TextStyle(color: ColorsManager.ofWhite, fontSize: 16, fontWeight: FontWeight.bold),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorsManager.gold, width: 1),
            borderRadius: BorderRadius.circular(15)
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorsManager.gold, width: 1),
            borderRadius: BorderRadius.circular(15)
        )
    ),
    textTheme: TextTheme(
      labelSmall: TextStyle(color: ColorsManager.ofWhite, fontWeight: FontWeight.bold, fontSize: 16),
      labelMedium: TextStyle(color: ColorsManager.white, fontWeight: FontWeight.w500, fontSize: 14),
      labelLarge: TextStyle(color: ColorsManager.white, fontWeight: FontWeight.bold, fontSize: 20),
      titleLarge: TextStyle(color: ColorsManager.black, fontWeight: FontWeight.bold, fontSize: 24),
      titleSmall: TextStyle(color: ColorsManager.black, fontWeight: FontWeight.w500, fontSize: 14),
      titleMedium: TextStyle(color: ColorsManager.ofWhite, fontWeight: FontWeight.bold, fontSize: 20),
      bodyMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ColorsManager.gold),
      bodyLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ColorsManager.gold)
    )
  );
  static ThemeData dark = ThemeData(

  );

}