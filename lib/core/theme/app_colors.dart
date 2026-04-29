import 'package:flutter/material.dart';

class AppColors {
  static final light = LightThemeColors();
  static final dark = DarkThemeColors();

  static const dhbBlue = Color(0xFF002964);
  static const dhbLightBlue = Color(0xFFE5EEFF);
  static const dhbOrange = Color(0xFFFC9F15);
  static const dhbBlackSec = Color(0xFF8A8A8E);
  static const dhbGreyMedium = Color(0xFFF8F5FE);

  /// dark
  static const dhbBlueDark = Color(0xFF004996);
  static const dhbOrangeDark = Color(0xFFFCAA2E);
  static const cardBgDark = Color(0xFF0D1524);
  static const tabbar = Color(0x7676803D);
  static const containerDark = Color(0xFF2C2C2E);
  static const dhbGreyMediumDark = Color(0xFF323232);

  /// farmer
  static const sClubMainText = Color(0xFF1C1C1C);
  static const grayBackground = Color(0xFFF0F0F0);
  static const inputError = Color(0xFFFF3D00);
  static const mainGreen = Color(0xFF328E19);
  static const basicTarif = Color(0xFF777777);
  static const scaffoldBg = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF161616);
  static const mainDark = Color(0xFF222222);
  static const textSecondary = Color(0xFF777777);
  static const bgBlack = Color(0xFFF0F0F3);
  static const greenBg = Color(0xFF61BB46);
  static const textWrite = Color(0xFF6F6D73);
}

class LightThemeColors {
  final scaffoldBg = const Color(0xFFF8F5FE);
  final inputIconColor = const Color(0xFFAEAEB2);
  final inputBg = Color(0xFFF0F0F0);
  final hintColor = Color.fromRGBO(102, 102, 102, 0.9);
  final checkboxColor = const Color(0xFFDADADA);
  final systemBlue = const Color(0xFF004996);
  final lightVaweBlue = const Color(0xFFF9F5FF);
  final doneColor = const Color(0xff208B4E);
  final systemGrey = const Color(0xFF636366);
}

class DarkThemeColors {
  final scaffoldBg = const Color(0xFF1A1A1A);
  final inputIconColor = AppColors.dhbBlue;
  final inputBg = const Color(0xFF1C1C1E);
  final hintColor = const Color(0xFF8A8A8E);
  final checkboxColor = const Color(0xFFDADADA);
  final systemBlue = AppColors.dhbBlueDark;
  final lightVaweBlue = const Color(0xFF0D0D0D);
  final doneColor = const Color(0xff208B4E);
  final systemGrey = const Color(0xFF1C1C1E);
}
