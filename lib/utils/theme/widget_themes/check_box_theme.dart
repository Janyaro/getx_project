import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class MyCheckBoxTheme {
  static final CheckboxThemeData lightCheckBox = CheckboxThemeData(
    shape: BeveledRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(USizes.xs),
    ),
    checkColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return MyColors.white;
      } else {
        return MyColors.black;
      }
    }),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return MyColors.primary;
      } else {
        return Colors.transparent;
      }
    }),
  );

  static final CheckboxThemeData darkCheckBox = CheckboxThemeData(
    shape: BeveledRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(USizes.xs),
    ),
    checkColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return MyColors.white;
      } else {
        return MyColors.black;
      }
    }),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return MyColors.primary;
      } else {
        return Colors.transparent;
      }
    }),
  );
}
