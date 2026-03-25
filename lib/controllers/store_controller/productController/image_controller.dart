import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class ImageController extends GetxController {
  static ImageController get instance => Get.find();

  RxString selectedImage = ''.obs;

  List<String> getAllImage(ProductModel product) {
    Set<String> image = {};

    // load thumbnail
    if (product.thumbnail.isNotEmpty) {
      image.add(product.thumbnail);
      // assign thumbnail as selectedImage
      selectedImage.value = product.thumbnail;
    }

    // load all images of products
    if (product.images != null && product.images!.isNotEmpty) {
      image.addAll(product.images!);
    }

    if (product.productVariations != null &&
        product.productVariations!.isNotEmpty) {
      List<String> variationImage = product.productVariations!
          .where((e) => e.image.isNotEmpty) // Filter out empty images
          .map((e) => e.image)
          .toList();
      image.addAll(variationImage);
    }
    return image.toList();
  }

  void largeImage(String image) {
    Get.to(
      fullscreenDialog: true,
      () => Dialog.fullscreen(child: Column(children: [
        
      ],
    )),
    );
  }
}
