import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class AppTheme {
  //********************************// Light Theme //**********************************//
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'FF Hekaya Light',
    scaffoldBackgroundColor: AppColors.lightWithe,
    primaryColor: AppColors.primaryLightBlue,
    primaryColorLight: AppColors.lightWithe,
    hintColor: AppColors.lightGrey,
    textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24,
          color: AppColors.primaryLightBlue,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          color: AppColors.lightBlack,
        ),
        titleLarge: TextStyle(
          color: AppColors.primaryLightBlue, 
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: TextStyle(fontSize: 32, color: AppColors.lightWithe),
        bodySmall: TextStyle(
          color: AppColors.lightfield,
          fontSize: 20,
        )),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: AppColors.lightfield,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(40),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(
        fontSize: 20,
        color: AppColors.lightfield,
      ),
      labelStyle: const TextStyle(
        color: AppColors.lightfield,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(40),
        borderSide:
            const BorderSide(color: AppColors.primaryLightBlue, width: 2),
      ),
      filled: true,
      fillColor: Colors.grey[200],
    ),
    cardColor: AppColors.secondaryLightBlue,
    iconTheme: const IconThemeData(
      color: AppColors.secondaryLightBlue,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: AppColors.lightWithe,
    ),
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryLightBlue,
      onPrimary: AppColors.lightWithe,
      secondary: AppColors.secondaryLightBlue,
      onSecondary: AppColors.lightBlack,
      error: Colors.red,
      onError: Colors.red,
      surface: AppColors.lightGrey,
      onSurface: AppColors.lightWithe,
    ),
  );

  //********************************// Dark Theme //**********************************//
  static ThemeData darkTheme = ThemeData(
    fontFamily: 'FF Hekaya Light',
    scaffoldBackgroundColor: AppColors.backGroundDark,
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDarkBlue,
    primaryColorDark: AppColors.primaryDarkGrey,
    hintColor: AppColors.textfielcolor,
    indicatorColor: AppColors.primaryDarkBlue,
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      prefixIconColor: AppColors.textfielcolor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(40),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(
        fontSize: 20,
        color: AppColors.titleDarkTheme,
      ),
      labelStyle: const TextStyle(
        color: AppColors.textDarkTheme,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(40),
        borderSide:
            const BorderSide(color: AppColors.primaryDarkBlue, width: 2),
      ),
      filled: true,
      fillColor: AppColors.primaryDarkGrey,
    ),
    textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24,
          color: AppColors.primaryDarkBlue,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          color: AppColors.textDarkTheme,
        ),
        titleLarge: TextStyle(
          color: AppColors.primaryDarkBlue,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: TextStyle(fontSize: 32, color: AppColors.textDarkTheme),
        bodySmall: TextStyle(
          color: AppColors.textDarkTheme,
          fontSize: 20,
        )),
    cardColor: AppColors.primaryDarkGrey,
    iconTheme: const IconThemeData(
      color: AppColors.secondaryDarkGrey,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: AppColors.primaryDarkGrey,
    ),
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDarkBlue,
      onPrimary: AppColors.textDarkTheme,
      secondary: AppColors.primaryDarkGrey,
      onSecondary: AppColors.textDarkTheme,
      error: Colors.red,
      onError: Colors.red,
      surface: AppColors.secondaryDarkGrey,
      onSurface: AppColors.titleDarkTheme,
    ),
  );
}
