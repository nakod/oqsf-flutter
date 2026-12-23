
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/app/utils/styles/text_styles.dart';

/// Light theme
final ThemeData appDefaultTheme = ThemeData(
  primaryColor: AppColors.primaryOpacityColor,
  dialogBackgroundColor: AppColors.lightGray,
  cardColor: AppColors.primaryOpacityColor,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
  backgroundColor: AppColors.primaryOpacityColor,
  elevation: 2,
  selectedItemColor: Colors.white,
  unselectedItemColor: Colors.white60,
  selectedLabelStyle: TextStyle(color: Colors.white, fontFamily: FontFamily.montserrat),
  unselectedLabelStyle: TextStyle(color: Colors.white60, fontFamily:  FontFamily.montserrat)),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: AppColors.primaryOpacityColor
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.white,
    elevation: 0,
    toolbarTextStyle: TextTheme(
      titleLarge: AppTextStyle.xxxLargeBlack,
    ).bodyLarge,
    titleTextStyle: TextTheme(
      titleLarge: AppTextStyle.xxxLargeBlack,
    ).titleLarge,
    systemOverlayStyle: SystemUiOverlayStyle.light,
  ),
  fontFamily: FontFamily.montserrat,
  scaffoldBackgroundColor: AppColors.white,
  iconTheme: const IconThemeData(color: AppColors.black, size: 25),
  textTheme: TextTheme(
    headlineLarge: AppTextStyle.xxxLargeBlack,
    headlineMedium: AppTextStyle.xLargeBlack,
    titleMedium: AppTextStyle.xSmallBlack,
    titleSmall: AppTextStyle.smallBlack,
    bodyLarge: AppTextStyle.largeBlack,
    bodyMedium: AppTextStyle.mediumBlack,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),
  ),
  colorScheme: ColorScheme.fromSwatch().copyWith(secondary: AppColors.primaryColor),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.grey.shade500,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primaryColor, width: 0.2)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      errorMaxLines: 2,
      errorStyle: TextStyle(height: 0),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.red, width: 0.5),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.red, width: 0.3),
        borderRadius: BorderRadius.circular(10),
      ),
    )
  ),
  inputDecorationTheme: InputDecorationTheme(
    fillColor: AppColors.white,
    filled: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10 ),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(color: AppColors.black, width: 0.2)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(5),
      borderSide: const BorderSide(color: AppColors.black, width: 0.2),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.primaryColor, width: 0.6),
      borderRadius: BorderRadius.circular(5),
    ),
    errorMaxLines: 2,
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.red, width: 0.5),
      borderRadius: BorderRadius.circular(5),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.red, width: 0.3),
      borderRadius: BorderRadius.circular(5),
    ),
  ),
);