import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.mainColor,
    scaffoldBackgroundColor: AppColors.backgroundColorLight,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundColorLight,
      foregroundColor: AppColors.mainTextColorLight,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.mainColor),
      titleTextStyle: TextStyle(
        color: AppColors.mainTextColorLight,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    ),
    iconTheme: IconThemeData(color: AppColors.mainColor),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: AppColors.mainColor,
      secondary: AppColors.mainColorDark,
      brightness: Brightness.light,
      surface: AppColors.backgroundColorLight,
      onPrimary: Colors.white,
      onSurface: AppColors.mainTextColorLight,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainColor,
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundColorLight,
      selectedItemColor: AppColors.mainColor,
      unselectedItemColor: AppColors.subtitleColor,
      type: BottomNavigationBarType.fixed,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColor.withAlpha(100)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColor, width: 2),
      ),
      filled: true,
      fillColor: Colors.white,
      labelStyle: TextStyle(color: AppColors.mainColor),
      prefixIconColor: AppColors.mainColor,
      suffixIconColor: AppColors.mainColor,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.mainTextColorLight),
      bodyMedium: TextStyle(color: AppColors.mainTextColorLight),
      bodySmall: TextStyle(color: AppColors.subtitleColor),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.mainColorDark,
    scaffoldBackgroundColor: AppColors.backgroundColorDark,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundColorDark,
      foregroundColor: AppColors.mainTextColorDark,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.mainColorDark),
      titleTextStyle: TextStyle(
        color: AppColors.mainTextColorDark,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    ),
    iconTheme: IconThemeData(color: AppColors.mainColorDark),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: AppColors.mainColorDark,
      secondary: AppColors.mainColor,
      brightness: Brightness.dark,
      surface: AppColors.backgroundColorDark,
      onPrimary: Colors.white,
      onSurface: AppColors.mainTextColorDark,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainColorDark,
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundColorDark,
      selectedItemColor: AppColors.mainColorDark,
      unselectedItemColor: AppColors.subtitleColor,
      type: BottomNavigationBarType.fixed,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColorDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColorDark.withAlpha(100)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.mainColorDark, width: 2),
      ),
      filled: true,
      fillColor: AppColors.backgroundColorDark,
      labelStyle: TextStyle(color: AppColors.mainColorDark),
      prefixIconColor: AppColors.mainColorDark,
      suffixIconColor: AppColors.mainColorDark,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.mainTextColorDark),
      bodyMedium: TextStyle(color: AppColors.mainTextColorDark),
      bodySmall: TextStyle(color: AppColors.subtitleColor),
    ),
  );
}
