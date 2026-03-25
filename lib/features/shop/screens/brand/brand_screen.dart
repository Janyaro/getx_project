import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/sections/usectionheading.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/brands_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/brand/brand_product_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brand_card.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class BrandScreen extends StatefulWidget {
  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandsController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          'Brand',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2,
                ),
                itemCount: controller.models.length,
                itemBuilder: (context, index) {
                  final item = controller.models[index];
                  return BrandCard(
                    ontap: () => Get.to(
                      () => BrandProductScreen(
                        brandTitle: item.name,
                        brand: item,
                      ),
                    ),
                    isnetwork: true,
                    width: double.infinity,
                    // height: 80,
                    imageWidth: 40,
                    imageheight: 40,
                    border: Border.all(color: MyColors.darkGrey, width: 2),
                    brandImage: item.image,
                    brandName: item.name,
                    brandProduct: 'Total items ${item.productsCount}',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
