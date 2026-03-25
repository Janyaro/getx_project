import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/brands_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/brand/brand_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brand_card.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class BrandsListWidget extends StatelessWidget {
  const BrandsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandsController());
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Brand',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: MyColors.black,
                ),
              ),
              TextButton(
                onPressed: () {
                  Get.to(() => BrandScreen());
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 16,
                    color: MyColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          // Make sure you have data before building
          if (controller.models.isEmpty) {
            return const SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemCount: controller.models.length, // Use actual length
              itemBuilder: (context, index) {
                final brand = controller.models[index];
                return BrandCard(
                  isnetwork: true,
                  imageWidth: 80,
                  imageheight: 80,
                  border: Border.all(width: 2, color: MyColors.darkGrey),
                  width: 250,
                  brandImage: brand.image, // Use 'image' not 'imageUrl'
                  brandName: brand.name, // Add brand name
                  brandProduct:
                      '${brand.productsCount ?? 172} Products', // Use dynamic count
                );
              },
            ),
          );
        }),
      ],
    );
  }
}
