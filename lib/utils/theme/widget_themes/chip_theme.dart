import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class MyChipTheme {
  MyChipTheme._();

  static final ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: MyColors.grey,
    labelStyle: TextStyle(color: MyColors.black),
    selectedColor: MyColors.primary,
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: MyColors.white,
  );

  static final ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: MyColors.darkerGrey,
    labelStyle: TextStyle(color: MyColors.white),
    selectedColor: MyColors.primary,
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: MyColors.white,
  );
}
