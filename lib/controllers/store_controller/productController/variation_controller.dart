import 'package:get/get.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/image_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_variation_model.dart';

class VariationController extends GetxController {
  static VariationController get instance => Get.find();

  RxMap selectedAttributies = {}.obs;
  Rx<ProductVariationModel> selectedVariation =
      ProductVariationModel.empty().obs;
  RxString selectedVariationStock = ''.obs;

  void onAttributesSelected(ProductModel prouct, productName, attributeValue) {
    Map<String, dynamic> selectedAttributies = Map<String, dynamic>.from(
      this.selectedAttributies,
    );
    selectedAttributies[productName] = attributeValue;
    this.selectedAttributies[productName] = attributeValue;

    ProductVariationModel selectedVariation = prouct.productVariations!
        .firstWhere(
          (variation) =>
              isSameAttributes(variation.attributeValues, selectedAttributies),
          orElse: () => ProductVariationModel.empty(),
        );
    if (selectedVariation.image.isNotEmpty) {
      ImageController.instance.selectedImage.value = selectedVariation.image;
    }

    this.selectedVariation(selectedVariation);
  }

  bool isSameAttributes(
    Map<String, dynamic> selectAttributies,
    Map<String, dynamic> variationAttributies,
  ) {
    if (selectAttributies.length != variationAttributies.length) return false;
    for (var key in variationAttributies.keys) {
      if (variationAttributies[key] != selectAttributies[key]) return false;
    }
    return true;
  }

  void getVariationStock() {
    selectedVariationStock.value = selectedVariation.value.stock > 0
        ? "In Stock"
        : "Out of Stock";
  }

  Set<String> getAvailableAttributeValues(
    List<ProductVariationModel> variations,
    String attributeName,
  ) {
    return variations
        .where(
          (variation) =>
              variation.stock > 0 &&
              variation.attributeValues.containsKey(attributeName) &&
              variation.attributeValues[attributeName] != null &&
              variation.attributeValues[attributeName]!.isNotEmpty,
        )
        .map((variation) => variation.attributeValues[attributeName]!)
        .toSet();
  }
}
