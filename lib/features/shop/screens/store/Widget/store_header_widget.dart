import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/cart_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/myappbar.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class StoreHeaderWidget extends StatelessWidget {
  const StoreHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            color: MyColors.primary,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(60),
              bottomRight: Radius.circular(60),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -10,
                right: -60,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: MyAppBar(
                    title: Text(
                      'Store',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: MyColors.white,
                      ),
                    ),
                    action: [
                      InkWell(
                        onTap: () {
                          Get.to(() => CartScreen());
                        },
                        child: Icon(
                          Iconsax.shopping_bag,
                          color: MyColors.white,
                        ),
                      ),
                    ],
                    backArrow: false,
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: -10,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                fillColor: MyColors.white,
                filled: true,
                hintText: 'Search',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
