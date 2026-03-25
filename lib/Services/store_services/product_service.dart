import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/helper/asset_to_file_helper.dart';

class ProductService extends GetxController {
  static ProductService get instance => Get.find();
  final firestore = FirebaseFirestore.instance;
  final cloudinary_service = CloudinaryService();
  final collectionName = 'Products';

  Future<void> uploadProducts(List<ProductModel> products) async {
    final Map<String, String> uplaodImageMap = {};
    for (var product in products) {
      try {
        final thumbnailImage = await AssetToFileHelper().assetToFile(
          product.thumbnail,
          "Products",
        );

        final response = await cloudinary_service.uploadImage(
          thumbnailImage,
          "products",
        );

        if (response.statusCode == 200) {
          final url = response.data['secure_url'];
          uplaodImageMap[product.thumbnail] = url;
          product.thumbnail = url;
        }

        if (product.images != null && product.images!.isNotEmpty) {
          List<String> imgUrl = [];
          for (var image in product.images!) {
            final imageFile = await AssetToFileHelper().assetToFile(
              image,
              "Products",
            );

            final response = await cloudinary_service.uploadImage(
              imageFile,
              "products",
            );

            if (response.statusCode == 200) {
              imgUrl.add(response.data['secure_url']);
            }
          }
          // product variation
          if (product.productVariations != null &&
              product.productVariations!.isNotEmpty) {
            for (var i = 0; i < product.images!.length; i++) {
              uplaodImageMap[product.images![i]] = imgUrl[i];
            }
            for (var variation in product.productVariations!) {
              final match = uplaodImageMap.entries.firstWhere(
                (entry) => entry.key == variation.image,
                orElse: () => const MapEntry('', ''),
              );
              if (match.key.isNotEmpty) {
                variation.image = match.value;
              }
            }
          }

          product.images!.clear();
          product.images!.assignAll(imgUrl);
        }

        firestore
            .collection(collectionName)
            .doc(product.id)
            .set(product.toJson());
        Get.snackbar(
          'Success',
          "Product Images is uploaded on firestore",
          backgroundColor: MyColors.success,
        );
      } catch (e) {
        print(e.toString());
        Get.snackbar('Error', e.toString(), backgroundColor: MyColors.error);
      }
    }
  }

  // get 4 feature products from firebase
  Future<List<ProductModel>> getFeaturedProducts() async {
    try {
      final query = await firestore
          .collection(collectionName)
          .where("isFeatured", isEqualTo: true)
          .limit(6)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } catch (e) {
      Get.snackbar('Error', e.toString());
      throw Exception(e.toString());
    }
  }

  Future<List<ProductModel>> getAllFeaturedproducts() async {
    try {
      final query = await firestore
          .collection(collectionName)
          .where("isFeatured", isEqualTo: true)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } catch (e) {
      Get.snackbar('Error', e.toString());
      throw Exception(e.toString());
    }
  }

  // get product by query
  Future<List<ProductModel>> getProductByQuery(Query query) async {
    try {
      final QuerySnapshot = await query.get();
      if (QuerySnapshot.docs.isNotEmpty) {
        List<ProductModel> products = QuerySnapshot.docs
            .map((document) => ProductModel.fromQuerySnapshot(document))
            .toList();
        return products;
      }
      return [];
    } catch (e) {
      Get.snackbar('Error', e.toString());
      throw Exception(e.toString());
    }
  }
  // get product by brand

  Future<List<ProductModel>> getProductByBrand({
    required String brandId,
    int limit = -1,
  }) async {
    try {
      // Build the query
      Query query = firestore
          .collection(collectionName)
          .where('brand.id', isEqualTo: brandId);

      // Apply limit if specified (and not -1)
      if (limit > 0) {
        query = query.limit(limit);
      }

      // Execute the query
      final querySnapshot = await query.get();

      if (querySnapshot.docs.isNotEmpty) {
        List<ProductModel> products = querySnapshot.docs
            .map((document) => ProductModel.fromQuerySnapshot(document))
            .toList();
        return products;
      }

      return [];
    } catch (e) {
      print('Error fetching products by brand: $e');
      // Return empty list instead of throwing or printing
      return [];
    }
  }

  // get favourite products id from firebase
  Future<List<ProductModel>> getFavouriteProductIds(
    List<String> productIds,
  ) async {
    try {
      final query = await firestore
          .collection(collectionName)
          .where(FieldPath.documentId, whereIn: productIds)
          .limit(6)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } catch (e) {
      Get.snackbar('Error', e.toString());
      throw Exception(e.toString());
    }
  }

  // Add this to your ProductService class
  Future<List<ProductModel>> getProductsByCategory({
    required String categoryId,
    int limit = -1,
  }) async {
    try {
      // Build the query
      Query query = firestore
          .collection(collectionName)
          .where('categoryId', isEqualTo: categoryId);

      // Apply limit if specified (and not -1)
      if (limit > 0) {
        query = query.limit(limit);
      }

      // Execute the query
      final querySnapshot = await query.get();

      if (querySnapshot.docs.isNotEmpty) {
        List<ProductModel> products = querySnapshot.docs
            .map((document) => ProductModel.fromQuerySnapshot(document))
            .toList();
        return products;
      }

      return [];
    } catch (e) {
      print('Error fetching products by category: $e');
      return [];
    }
  }
}
