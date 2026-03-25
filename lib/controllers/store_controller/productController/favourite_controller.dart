import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_ecommerce_app/Services/store_services/product_service.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class FavouriteController extends GetxController {
  static FavouriteController get instance => Get.find();

  // Don't initialize these at declaration time
  late final AuthenticationController authController;
  late final GetStorage storage;

  RxMap<String, bool> favourite = <String, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize dependencies here, after controller is created
    initializeDependencies();
  }

  Future<void> initializeDependencies() async {
    // Get the AuthenticationController instance safely
    try {
      authController = Get.find<AuthenticationController>();
    } catch (e) {
      // If not found, you might want to handle this gracefully
      // Perhaps redirect to login or show an error
      print('AuthenticationController not found: $e');
      return;
    }

    // Initialize storage with user ID
    storage = GetStorage(authController.UserInfo.currentUser.uid);

    // Now initialize favourites
    await initFavourite();
  }

  void toogleFavourite(String productId) {
    if (favourite.containsKey(productId)) {
      favourite.remove(productId);
      saveToStorage();
      Get.snackbar('Success', 'Product has been removed from the wishlist');
    } else {
      favourite[productId] = true;
      saveToStorage();
      Get.snackbar('Success', 'Product has been added to the wishlist');
    }
  }

  Future<void> initFavourite() async {
    try {
      String? encodedFavourite = storage.read('favourite');
      if (encodedFavourite == null) return;
      Map<String, dynamic> storedFavourite =
          jsonDecode(encodedFavourite) as Map<String, dynamic>;
      favourite.assignAll(
        storedFavourite.map((key, value) => MapEntry(key, value as bool)),
      );
    } catch (e) {
      print('Error initializing favourites: $e');
    }
  }

  void saveToStorage() {
    storage.write('favourite', jsonEncode(favourite));
  }

  bool isFavourite(String productId) {
    return favourite[productId] ?? false;
  }

  Future<List<ProductModel>> getFavouriteProduct() async {
    final productsId = favourite.keys.toList();
    return await ProductService.instance.getFavouriteProductIds(productsId);
  }
}
