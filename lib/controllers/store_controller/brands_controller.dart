import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/Services/store_services/brand_services.dart';
import 'package:getx_ecommerce_app/Services/store_services/product_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class BrandsController extends GetxController {
  static BrandsController get instance => Get.find();
  RxList<BrandModel> models = <BrandModel>[].obs;
  RxBool isloading = false.obs;

  final brand_service = Get.put(BrandServices());

  void onInit() {
    fetchBannerImage();
    super.onInit();
  }

  Future<void> fetchBannerImage() async {
    try {
      isloading.value = true;
      final bannerlist = await brand_service.fetchBrand();
      models.assignAll(bannerlist);
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: MyColors.error);
    } finally {
      isloading.value = false;
    }
  }

  // get productby brandName
  Future<List<ProductModel>> getBrandProduct(String brandId) async {
    try {
      List<ProductModel> products = await ProductService.instance
          .getProductByBrand(brandId: brandId);
      return products;
    } catch (e) {
      Get.snackbar('Error', e.toString());
      return [];
    }
  }

  Future<List<BrandModel>> getBrandByCategory(String categoryId) async {
    try {
      final brand = await brand_service.fetchBrandByCategory(categoryId);
      return brand;
    } catch (e) {
      print(e);
      return [];
    }
  }
}
