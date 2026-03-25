import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class MyAppBarTheme {
  static final AppBarTheme lightThemeData = AppBarTheme(
    elevation: 0,
    backgroundColor: Colors.transparent,
    centerTitle: false,

    shape: BeveledRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(USizes.xs),
    ),
  );
  static final AppBarTheme darkThemeData = AppBarTheme(
    elevation: 0,
    backgroundColor: Colors.transparent,
    centerTitle: false,

    shape: BeveledRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(USizes.xs),
    ),
  );
}
