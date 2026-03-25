import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/banners_model.dart';
import 'package:getx_ecommerce_app/utils/helper/asset_to_file_helper.dart';

class BannerService extends GetxController {
  final firebase = FirebaseFirestore.instance;
  final cloudinaryService = Get.put(CloudinaryService());
  final collectionName = "Banners";

  Future<void> uploadBanners(List<BannerModel> banners) async {
    for (var banner in banners) {
      final image = await AssetToFileHelper().assetToFile(
        banner.imageUrl,
        "Banners",
      );

      final response = await cloudinaryService.uploadImage(image, "Banners");

      if (response.statusCode == 200) {
        banner.imageUrl = response.data['secure_url'];
      }

      await firebase.collection(collectionName).doc().set(banner.toJson());
    }
    Get.snackbar('Success', 'banner upload completed');
  }

  Future<List<BannerModel>> fetchBanner() async {
    try {
      final query = await firebase
          .collection(collectionName)
          .where('active', isEqualTo: true)
          .get();
      if (query.docs.isNotEmpty) {
        List<BannerModel> bannerlist = query.docs
            .map((document) => BannerModel.fromDocument(document))
            .toList();
        return bannerlist;
      }
      return [];
    } catch (e) {
      throw Exception("the banner exception ${e}");
    }
  }
}
