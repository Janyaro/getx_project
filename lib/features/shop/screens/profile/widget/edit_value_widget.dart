import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class EditValueInput extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback ontap;
  const EditValueInput({
    super.key,
    required this.title,
    required this.value,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: MyColors.darkGrey,
          ),
        ),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: MyColors.black,
            ),
          ),
        ),
        IconButton(onPressed: ontap, icon: Icon(Iconsax.arrow_right, size: 30)),
      ],
    );
  }
}
