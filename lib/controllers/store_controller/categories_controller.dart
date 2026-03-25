import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:getx_ecommerce_app/Services/store_services/categories_services.dart';
import 'package:getx_ecommerce_app/Services/store_services/product_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class CategoriesController extends GetxController {
  static CategoriesController get instance => Get.find();

  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featureCategories = <CategoryModel>[].obs;
  RxBool isCategoryLoading = false.obs;
  final categoryService = Get.put(CategoriesServices());

  @override
  void onInit() {
    super.onInit();
    fetchCategories(); // ✅ fetch categories when controller is initialized
  }

  Future<void> fetchCategories() async {
    try {
      isCategoryLoading.value = true;

      final categories = await CategoriesServices().getAllCategories();
      allCategories.assignAll(categories);

      // Make sure the field name matches your CategoryModel
      featureCategories.assignAll(
        categories.where((c) => c.isFeatured == true).toList(),
      );

      print("Fetched ${allCategories.length} categories"); // debug
      print("Featured: ${featureCategories.length}");
    } catch (e) {
      print("Fetch categories error: $e");
    } finally {
      isCategoryLoading.value = false;
    }
  }

  Future<List<CategoryModel>> fetchSubCategoryItems(String categoryId) async {
    try {
      List<CategoryModel> categoryItems = await CategoriesServices.instance
          .getSubCategoriesItems(categoryId);
      return categoryItems;
    } catch (e) {
      Get.snackbar('Error', 'Error is occur fetching the internet');
      return [];
    }
  }

  Future<List<CategoryModel>> fetchCategoryItems(String categoryId) async {
    try {
      List<CategoryModel> categoryItems = await CategoriesServices.instance
          .getCategoriesItems(categoryId);
      return categoryItems;
    } catch (e) {
      Get.snackbar('Error', 'Error is occur fetching the internet');
      return [];
    }
  }

  // In your CategoriesController
  Future<List<ProductModel>> fetchCategoryProducts(String categoryId) async {
    try {
      // Using the method above with default limit of 4
      List<ProductModel> products = await ProductService.instance
          .getProductsByCategory(
            categoryId: categoryId,
            limit: 4, // You can change this limit as needed
          );
      return products;
    } catch (e) {
      Get.snackbar('Error', 'Error occurred fetching products');
      return [];
    }
  }
}
