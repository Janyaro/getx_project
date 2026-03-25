import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_category_model.dart';
import 'package:getx_ecommerce_app/utils/helper/asset_to_file_helper.dart';

class CategoriesServices extends GetxController {
  static CategoriesServices get instance => Get.find();
  final cloudinaryService = Get.find<CloudinaryService>();
  final db = FirebaseFirestore.instance;
  final String collectionName = "Category";

  Future<void> uploadCategories(List<CategoryModel> categories) async {
    for (var category in categories) {
      try {
        File file = await AssetToFileHelper().assetToFile(
          category.image,
          "Category",
        );

        final response = await cloudinaryService.uploadImage(file, "Category");

        if (response.statusCode == 200) {
          category.image = response.data['secure_url'];
        }

        await db
            .collection(collectionName)
            .doc(category.id)
            .set(category.toJson());
      } catch (e) {
        print("Category upload failed for ${category.name}: $e");
        continue; // skip this category
      }
    }

    Get.snackbar('Success', 'Categories upload completed');
  }

  Future<List<CategoryModel>> getAllCategories() async {
    final query = await db.collection(collectionName).get();
    return query.docs.map((doc) => CategoryModel.fromSnapshot(doc)).toList();
  }

  Future<void> uploadBrandCategory(
    List<BrandCategoryModel> brandcategory,
  ) async {
    try {
      for (var category in brandcategory) {
        await db.collection('BrandCategory').doc().set(category.toJson());
        print('${category.categoryId}');
      }
    } catch (e) {}
  }

  Future<void> uploadProductCategory(
    List<ProductCategoryModel> productcategory,
  ) async {
    try {
      for (var category in productcategory) {
        await db.collection('ProductCategory').doc().set(category.toJson());
        print('${category.productId}');
      }
    } catch (e) {}
  }

  // fetch sub category items
  Future<List<CategoryModel>> getSubCategoriesItems(String categoryId) async {
    final query = await db
        .collection(collectionName)
        .where('parentId', isEqualTo: categoryId)
        .get();
    if (query.docs.isNotEmpty) {
      List<CategoryModel> categoryItems = query.docs
          .map((doc) => CategoryModel.fromSnapshot(doc))
          .toList();
      return categoryItems;
    }
    return [];
  }

  Future<List<CategoryModel>> getCategoriesItems(
    String categoryId, {
    int limit = 4,
  }) async {
    try {
      Query query = db
          .collection(collectionName)
          .where('categoryId', isEqualTo: categoryId);

      if (limit > 0) {
        query = query.limit(limit);
      }

      final querySnapshot = await query.get();

      if (querySnapshot.docs.isNotEmpty) {
        List<CategoryModel> categoryItems = querySnapshot.docs.map((doc) {
          // Convert the document data to Map<String, dynamic>
          final data = doc.data() as Map<String, dynamic>? ?? {};
          return CategoryModel.fromSnapshot(
            doc as DocumentSnapshot<Map<String, dynamic>>,
          );
        }).toList();
        return categoryItems;
      }

      return [];
    } catch (e) {
      print('Error fetching category items: $e');
      return [];
    }
  }
}
