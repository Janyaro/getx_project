import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/helper/myhelper.dart';

class Mychip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Function(bool)? ontap;
  const Mychip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    final isColor = Myhelper.getColor(text) != null;
    return ChoiceChip(
      label: isColor
          ? SizedBox()
          : Text(
              text,
              style: TextStyle(
                color: isSelected ? MyColors.white : MyColors.black,
              ),
            ),
      selected: isSelected,
      onSelected: ontap,
      shape: isColor ? CircleBorder() : null,
      padding: isColor ? EdgeInsets.zero : null,
      labelPadding: isColor ? EdgeInsets.zero : null,
      avatar: isColor
          ? Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Myhelper.getColor(text),
                shape: BoxShape.circle,
              ),
            )
          : null,
      backgroundColor: isColor ? Myhelper.getColor(text) : null,
    );
  }
}
