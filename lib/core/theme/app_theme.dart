import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static final _border = OutlineInputBorder(
    // borderRadius: BorderRadius.circular(16.r),
    // borderSide: const BorderSide(
    //   color: Color(0xFFD9D9D9),
    //   width: 1,
    // ),
    borderRadius: BorderRadius.circular(12.r),
    borderSide: const BorderSide(
      color: Colors.transparent,
      width: 1,
    ),
  );
  // final _border = OutlineInputBorder(
  //   borderRadius: BorderRadius.circular(12),
  //   borderSide: const BorderSide(
  //     color: Colors.transparent,
  //     width: 1,
  //   ),
  // );

  static ThemeData get lightTheme {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      canvasColor: Colors.white,
      primaryColorDark: Colors.black,
      primaryColorLight: Colors.white,
      cardColor: AppColors.dhbLightBlue,
      hintColor: AppColors.light.hintColor,
      highlightColor: Colors.white,
      primaryColor: AppColors.dhbBlue,
      dividerColor: Colors.black.withOpacity(0.05),
      dividerTheme: DividerThemeData(
        color: Colors.black.withOpacity(0.05),
        space: 16.h,
      ),
      secondaryHeaderColor: AppColors.dhbLightBlue,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        displayMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        displaySmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        titleMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        titleSmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        headlineLarge: TextStyle(
          fontFamily: 'Raleway',
          color: Color(0xFF636366),
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.sClubMainText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(AppColors.dhbOrange),
          foregroundColor: WidgetStateProperty.all(Colors.white),
          elevation: WidgetStateProperty.all(0),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
          ),
          textStyle: WidgetStateProperty.all(
            const TextStyle(
              color: Colors.white,
              fontFamily: 'Raleway',
              fontWeight: FontWeight.w400,
              letterSpacing: -0.4,
            ),
          ),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFFFFFFFF),
        selectedItemColor: AppColors.dhbBlue,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        unselectedLabelStyle: TextStyle(
          color: AppColors.sClubMainText,
          fontSize: 12,
          fontFamily: 'Raleway',
        ),
        selectedLabelStyle: TextStyle(
          color: AppColors.dhbBlue,
          fontFamily: 'Raleway',
          fontSize: 12,
        ),
      ),
      primaryIconTheme: const IconThemeData(color: AppColors.dhbBlue),
      inputDecorationTheme: InputDecorationTheme(
        border: _border,
        focusedBorder: _border,
        enabledBorder: _border,
        errorBorder: _border.copyWith(
          borderSide: BorderSide(color: AppColors.inputError),
        ),
        focusedErrorBorder: _border.copyWith(
          borderSide: BorderSide(color: AppColors.inputError),
        ),
        fillColor: Color(0xFFF0F0F3),
        prefixIconColor: AppColors.light.inputIconColor,
        suffixIconColor: AppColors.light.inputIconColor,
        labelStyle: TextStyle(
          color: const Color(0xFF000000),
          fontSize: 16.sp,
          fontFamily: 'Raleway',
          letterSpacing: -0.4,
        ),
        floatingLabelStyle: TextStyle(
          color: AppColors.light.hintColor,
          fontSize: 16.sp,
          fontFamily: 'Raleway',
          letterSpacing: -0.4,
        ),
        filled: true,
        hintStyle: TextStyle(
          color: AppColors.light.hintColor,
          fontSize: 16.sp,
          letterSpacing: -0.4,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w400,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 18.w),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all(AppColors.dhbBlue),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Colors.transparent, width: 0),
        ),
        overlayColor: WidgetStateProperty.all(AppColors.light.checkboxColor),
        side: BorderSide(color: AppColors.light.checkboxColor, width: 1.5),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
        centerTitle: false,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: const Color(0xFF0D0D0D),
      canvasColor: AppColors.dark.inputBg,
      dividerColor: Colors.white.withOpacity(0.05),
      dividerTheme: DividerThemeData(
        color: Colors.white.withOpacity(0.05),
        space: 16.h,
      ),
      primaryColorDark: Colors.white,
      primaryColorLight: AppColors.dhbBlueDark,
      cardColor: AppColors.dhbBlueDark,
      primaryColor: AppColors.dhbBlueDark,
      highlightColor: AppColors.dark.systemGrey,
      secondaryHeaderColor: AppColors.cardBgDark,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        displayMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        displaySmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        titleMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        titleSmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlackSec,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlackSec,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlackSec,
        ),
        headlineLarge: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Raleway',
          color: AppColors.dhbBlueDark,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(AppColors.dhbOrangeDark),
          foregroundColor: WidgetStateProperty.all(Colors.white),
          elevation: WidgetStateProperty.all(0),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
          ),
          textStyle: WidgetStateProperty.all(
            const TextStyle(
              color: Colors.white,
              fontFamily: 'Raleway',
              fontWeight: FontWeight.w400,
              letterSpacing: -0.4,
            ),
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.dark.lightVaweBlue,
        selectedItemColor: AppColors.dhbBlue,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        unselectedLabelStyle: const TextStyle(
          color: AppColors.dhbBlackSec,
          fontSize: 12,
          fontFamily: 'Raleway',
        ),
        selectedLabelStyle: const TextStyle(
          color: AppColors.dhbBlueDark,
          fontFamily: 'Raleway',
          fontSize: 12,
        ),
      ),
      primaryIconTheme: const IconThemeData(color: AppColors.dhbBlueDark),
      inputDecorationTheme: InputDecorationTheme(
        border: _border,
        focusedBorder: _border,
        enabledBorder: _border,
        errorBorder: _border.copyWith(
          borderSide: BorderSide(color: AppColors.inputError),
        ),
        focusedErrorBorder: _border.copyWith(
          borderSide: BorderSide(color: AppColors.inputError),
        ),
        fillColor: AppColors.dark.inputBg,
        prefixIconColor: AppColors.light.inputIconColor,
        suffixIconColor: AppColors.light.inputIconColor,
        labelStyle: TextStyle(
          color: const Color(0xFF000000),
          fontSize: 16.sp,
          fontFamily: 'Raleway',
          letterSpacing: -0.4,
        ),
        floatingLabelStyle: TextStyle(
          color: AppColors.light.hintColor,
          fontSize: 16.sp,
          fontFamily: 'Raleway',
          letterSpacing: -0.4,
        ),
        filled: true,
        hintStyle: TextStyle(
          color: AppColors.light.hintColor,
          fontSize: 16.sp,
          letterSpacing: -0.4,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w400,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 18.w),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all(AppColors.dhbBlue),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Colors.transparent, width: 0),
        ),
        overlayColor: WidgetStateProperty.all(AppColors.light.checkboxColor),
        side: BorderSide(color: AppColors.light.checkboxColor, width: 1.5),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

enum AppThemeMode { light, dark, system }

extension AppThemeModeExtension on AppThemeMode {
  ThemeMode get title {
    if (this == AppThemeMode.light) {
      return ThemeMode.light;
    } else if (this == AppThemeMode.dark) {
      return ThemeMode.dark;
    } else {
      return ThemeMode.system;
    }
  }
}
