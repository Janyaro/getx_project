import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class USectionHeading extends StatelessWidget {
  final String sectionHeading;
  final String? ontapTitle;
  final VoidCallback? ontap;

  const USectionHeading({
    super.key,
    required this.sectionHeading,
    required this.ontapTitle,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          sectionHeading,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: ontap,
          child: Text(
            ontapTitle!,
            style: TextStyle(fontSize: 16, color: MyColors.primary),
          ),
        ),
      ],
    );
  }
}
