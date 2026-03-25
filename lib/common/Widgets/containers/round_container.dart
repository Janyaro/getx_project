import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/sections/usectionheading.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/detail_row.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class RoundContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget child;
  final Color? bgcolor;
  final bool? isborder;
  const RoundContainer({
    super.key,
    this.width,
    this.height,
    required this.child,
    this.bgcolor,
    this.isborder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgcolor,
        border: isborder == true
            ? Border.all(color: MyColors.darkerGrey, width: 2)
            : Border.all(width: 0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: child,
    );
  }
}
