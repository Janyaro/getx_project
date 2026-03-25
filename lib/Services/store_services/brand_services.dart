import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_model.dart';
import 'package:getx_ecommerce_app/utils/helper/asset_to_file_helper.dart';

class BrandServices extends GetxController {
  final firebase = FirebaseFirestore.instance;
  final cloudinaryService = Get.put(CloudinaryService());
  final collectionName = "Brands";
  Future<void> uploadBrand(List<BrandModel> brands) async {
    try {
      for (var brand in brands) {
        final image = await AssetToFileHelper().assetToFile(
          brand.image,
          "Brands",
        );

        final response = await cloudinaryService.uploadImage(image, "Brands");

        if (response.statusCode == 200) {
          brand.image = response.data['secure_url'];
        }

        await firebase.collection(collectionName).doc().set(brand.toJson());
      }
      Get.snackbar('Success', 'banner upload completed');
    } catch (e) {
      print(e);
      Get.snackbar('Error', e.toString());
    }
  }

  Future<List<BrandModel>> fetchBrand() async {
    try {
      final brandlist = await firebase.collection(collectionName).get();

      if (brandlist.docs.isNotEmpty) {
        List<BrandModel> list = brandlist.docs
            .map((doc) => BrandModel.fromSnapshot(doc))
            .toList();

        return list;
      }
      return [];
    } catch (e) {
      throw Exception('Error is occur $e');
    }
  }

  Future<List<BrandModel>> fetchBrandByCategory(String categoryId) async {
    try {
      final brandCategoryQuery = await firebase
          .collection('BrandCategory')
          .where('categoryId', isEqualTo: categoryId)
          .get();
      List<BrandCategoryModel> brandcategory = brandCategoryQuery.docs
          .map((doc) => BrandCategoryModel.fromSnapshot(doc))
          .toList();
      List<String> brandId = brandcategory
          .map((brandcategory) => brandcategory.brandId)
          .toList();

      final brandQuery = await firebase
          .collection('Brands')
          .where(FieldPath.documentId, whereIn: brandId)
          .limit(2)
          .get();
      List<BrandModel> brand = brandQuery.docs
          .map((doc) => BrandModel.fromSnapshot(doc))
          .toList();

      return brand;
    } catch (e) {
      throw Exception('Error is occur $e');
    }
  }
}
