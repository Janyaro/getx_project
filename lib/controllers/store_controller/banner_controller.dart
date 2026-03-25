import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/store_services/banner_service.dart';
import 'package:getx_ecommerce_app/features/shop/models/banners_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/banner_section.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class BannerController extends GetxController {
  RxList<BannerModel> bannerlist = <BannerModel>[].obs;
  RxBool isloading = false.obs;
  final banner_service = Get.put(BannerService());

  void onInit() {
    fetchBannerList();
    super.onInit();
  }

  Future<void> fetchBannerList() async {
    try {
      isloading.value = true;
      List<BannerModel> banners = await banner_service.fetchBanner();
      bannerlist.assignAll(banners);
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: MyColors.error);
    } finally {
      isloading.value = false;
    }
  }
}
