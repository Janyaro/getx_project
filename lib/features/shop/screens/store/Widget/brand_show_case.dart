import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/brands_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/tab_bar_view_item.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brand_card.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class BrandShowCase extends StatelessWidget {
  const BrandShowCase({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandsController());
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        padding: EdgeInsets.all(10),
        width: double.infinity,
        // height: 120,
        decoration: BoxDecoration(
          border: Border.all(color: MyColors.darkGrey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Obx(() {
              if (controller.models.isEmpty) {
                return CircularProgressIndicator();
              }
              return BrandCard(
                isnetwork: true,
                width: double.infinity,
                brandImage: controller.models[0].image,
                imageWidth: 40,
                imageheight: 40,
                brandName: controller.models[0].name,
                brandProduct:
                    "Total items ${controller.models[0].productsCount.toString()}",
              );
            }),

            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [ShowCaseImage(), ShowCaseImage(), ShowCaseImage()],
            ),
          ],
        ),
      ),
    );
  }
}
