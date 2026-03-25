import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';
import 'package:getx_ecommerce_app/utils/theme/widget_themes/appbar_theme.dart';
import 'package:getx_ecommerce_app/utils/theme/widget_themes/bottom_sheet_theme.dart';
import 'package:getx_ecommerce_app/utils/theme/widget_themes/check_box_theme.dart';
import 'package:getx_ecommerce_app/utils/theme/widget_themes/chip_theme.dart';
import 'package:getx_ecommerce_app/utils/theme/widget_themes/text_theme.dart';

class MyTheme {
  MyTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    brightness: Brightness.light,
    disabledColor: MyColors.grey,
    textTheme: MyTextTheme.lightTextTheme,
    scaffoldBackgroundColor: MyColors.white,
    chipTheme: MyChipTheme.lightChipTheme,
    appBarTheme: MyAppBarTheme.lightThemeData,
    bottomSheetTheme: MyBottomSheetTheme.lightBottomSheet,
    checkboxTheme: MyCheckBoxTheme.lightCheckBox,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    brightness: Brightness.dark,
    disabledColor: MyColors.grey,
    textTheme: MyTextTheme.darkTextTheme,
    scaffoldBackgroundColor: MyColors.black,
    chipTheme: MyChipTheme.darkChipTheme,
    appBarTheme: MyAppBarTheme.darkThemeData,
    bottomSheetTheme: MyBottomSheetTheme.darkBottomSheet,
    checkboxTheme: MyCheckBoxTheme.darkCheckBox,
  );
}
