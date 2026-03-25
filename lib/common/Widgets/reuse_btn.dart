import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class ReuseBtn extends StatelessWidget {
  final VoidCallback ontap;
  final String title;
  final Color btnColor;
  final Color textColor;
  final bool isloading;
  const ReuseBtn({
    super.key,
    required this.ontap,
    required this.title,
    this.btnColor = MyColors.primary,
    this.textColor = MyColors.white,
    this.isloading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          color: btnColor,
          border: Border.all(
            color: btnColor == MyColors.primary
                ? MyColors.primary
                : MyColors.black,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: isloading
              ? CircularProgressIndicator()
              : Text(
                  title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
        ),
      ),
    );
  }
}
