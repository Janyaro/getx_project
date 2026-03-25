import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/favourite_controller.dart';
import 'package:iconsax/iconsax.dart';

class FavouriteIcon extends StatelessWidget {
  final String productId;
  const FavouriteIcon({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouriteController());
    return Obx(
      () => IconButton(
        onPressed: () => controller.toogleFavourite(productId),
        icon: controller.isFavourite(productId)
            ? const Icon(Iconsax.heart5, size: 22, color: Colors.red)
            : const Icon(Iconsax.heart, size: 22),
      ),
    );
  }
}
