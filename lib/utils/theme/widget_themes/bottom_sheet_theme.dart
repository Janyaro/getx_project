import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class MyBottomSheetTheme {
  MyBottomSheetTheme._();

  static final BottomSheetThemeData lightBottomSheet = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: MyColors.white,
    modalBackgroundColor: MyColors.white,
    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static final BottomSheetThemeData darkBottomSheet = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: MyColors.black,
    modalBackgroundColor: MyColors.black,
    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );
}
