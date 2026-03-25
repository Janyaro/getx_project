import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/round_circular_image.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';

class PromoTextField extends StatelessWidget {
  const PromoTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          decoration: InputDecoration(
            hintText: 'Promo code',
            hintStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: MyColors.darkGrey),
            ),
          ),
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 80,
            height: 45,
            decoration: BoxDecoration(
              color: MyColors.darkGrey,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'Apply',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CheckOutItem extends StatelessWidget {
  const CheckOutItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(),
      child: Row(
        children: [
          RoundCircularImage(height: 80, imagae: MyImages.productImage1),
          SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Nike',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: MyColors.darkerGrey,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Iconsax.verify),
                ],
              ),
              Text(
                'Blue Shoes of Nike',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Text(
                    'Color',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: MyColors.darkGrey,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'blue',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Size',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: MyColors.darkGrey,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    '23',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: MyColors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
