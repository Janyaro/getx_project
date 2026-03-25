import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/Services/store_services/product_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class AllProductController extends GetxController {
  static AllProductController get instance => Get.find();
  final product_services = ProductService.instance;

  final RxString selectedOption = 'Name'.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;

  Future<List<ProductModel>> fetchProductByQuery(Query? query) async {
    try {
      if (query == null) return [];
      List<ProductModel> products = await product_services.getProductByQuery(
        query,
      );
      return products;
    } catch (e) {
      Get.snackbar('Error', e.toString());
      return [];
    }
  }

  void sortOption(String option) {
    selectedOption.value = option;
    switch (option) {
      case 'Name':
        products.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Lower Price':
        products.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'High Price':
        products.sort((a, b) => b.price.compareTo(a.price));
        break;
      default:
    }
  }

  void assignProduct(List<ProductModel> products) {
    this.products.assignAll(products);
    sortOption('Name');
  }
}
