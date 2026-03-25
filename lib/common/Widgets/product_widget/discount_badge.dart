import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class discountBadge extends StatelessWidget {
  final String text;
  const discountBadge({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 40,
      decoration: BoxDecoration(
        color: MyColors.warning.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: MyColors.white, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
