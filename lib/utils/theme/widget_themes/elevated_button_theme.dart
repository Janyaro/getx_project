import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class MyElevatedButtonTheme {
  static final ElevatedButtonThemeData lightelevatedTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: MyColors.primary,
          foregroundColor: MyColors.white,
          disabledBackgroundColor: MyColors.grey,
          disabledForegroundColor: MyColors.buttonDisable,
          side: BorderSide(color: MyColors.white),
          padding: EdgeInsets.symmetric(vertical: USizes.buttonHeight),
          textStyle: TextStyle(
            fontSize: 16,
            color: MyColors.white,
            fontWeight: FontWeight.w500,
          ),
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(USizes.buttonRadius),
          ),
        ),
      );

  static final ElevatedButtonThemeData darkelevatedTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: MyColors.primary,
          foregroundColor: MyColors.white,
          disabledBackgroundColor: MyColors.grey,
          disabledForegroundColor: MyColors.buttonDisable,
          side: BorderSide(color: MyColors.white),
          padding: EdgeInsets.symmetric(vertical: USizes.buttonHeight),
          textStyle: TextStyle(
            fontSize: 16,
            color: MyColors.white,
            fontWeight: FontWeight.w500,
          ),
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(USizes.buttonRadius),
          ),
        ),
      );
}
