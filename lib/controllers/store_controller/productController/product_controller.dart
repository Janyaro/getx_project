import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/store_services/product_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/utils/constant/enums.dart';

class ProductController extends GetxController {
  static ProductController get instace => Get.find();

  RxList<ProductModel> featureList = <ProductModel>[].obs;
  RxBool isloading = false.obs;
  final productService = Get.put(ProductService());

  void onInit() {
    fetchFeatureProducts();
    super.onInit();
  }

  Future<void> fetchFeatureProducts() async {
    try {
      isloading.value = true;
      final featureProduct = await productService.getFeaturedProducts();
      featureList.assignAll(featureProduct);
      print('product item fetch successfully');
    } catch (e) {
      print(e.toString());
    } finally {
      isloading.value = false;
    }
  }

  Future<List<ProductModel>> fetchAllFeatureProducts() async {
    try {
      final featureProduct = await productService.getAllFeaturedproducts();
      return featureProduct;
    } catch (e) {
      return [];
      print(e.toString());
    }
  }

  String? calculateCellPercentage(double originalPrice, double? sellPrice) {
    if (sellPrice == null || sellPrice <= 0.0) return null;
    if (originalPrice <= 0.0) return null;
    double percent = ((originalPrice - sellPrice) / originalPrice) * 100;
    return percent.toStringAsFixed(1);
  }

  String? getProductPrice(ProductModel product) {
    double smallPrice = double.infinity;
    double bigPrice = 0.0;

    if (product.productType == ProductType.single.toString()) {
      return product.salePrice > 0
          ? product.salePrice.toString()
          : product.price.toString();
    } else {
      for (var variation in product.productVariations!) {
        double variationPrice = variation.salePrice > 0
            ? variation.salePrice
            : variation.price;
        if (variationPrice > bigPrice) {
          bigPrice = variationPrice;
        }
        if (variationPrice < smallPrice) {
          smallPrice = variationPrice;
        }
      }
      if (smallPrice.isEqual(bigPrice)) {
        return bigPrice.toStringAsFixed(0);
      } else {
        return "\$${bigPrice.toStringAsFixed(0)} - \$${smallPrice.toStringAsFixed(0)}";
      }
    }
  }
}
