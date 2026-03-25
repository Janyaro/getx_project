import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class MyTextTheme {
  MyTextTheme._();

  static final TextTheme lightTextTheme = TextTheme(
    displayLarge: TextStyle().copyWith(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: MyColors.black,
    ),
    displayMedium: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),
    displaySmall: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),

    headlineLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),
    headlineMedium: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: MyColors.black,
    ),
    headlineSmall: TextStyle().copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: MyColors.black,
    ),

    titleLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),
    titleMedium: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w300,
      color: MyColors.black,
    ),
    titleSmall: TextStyle().copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: MyColors.black,
    ),

    bodyLarge: TextStyle().copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),
    bodyMedium: TextStyle().copyWith(
      fontSize: 17,
      fontWeight: FontWeight.w300,
      color: MyColors.black,
    ),
    bodySmall: TextStyle().copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: MyColors.black,
    ),
  );

  static final TextTheme darkTextTheme = TextTheme(
    displayLarge: TextStyle().copyWith(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: MyColors.white,
    ),
    displayMedium: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),
    displaySmall: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),

    headlineLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),
    headlineMedium: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: MyColors.white,
    ),
    headlineSmall: TextStyle().copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: MyColors.white,
    ),

    titleLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),
    titleMedium: TextStyle().copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w300,
      color: MyColors.white,
    ),
    titleSmall: TextStyle().copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: MyColors.white,
    ),

    bodyLarge: TextStyle().copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),
    bodyMedium: TextStyle().copyWith(
      fontSize: 17,
      fontWeight: FontWeight.w300,
      color: MyColors.white,
    ),
    bodySmall: TextStyle().copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: MyColors.white,
    ),
  );
}
