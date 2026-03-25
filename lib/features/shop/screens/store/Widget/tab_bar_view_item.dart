import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/vertical_product_widget.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/product_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brand_show_case.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class TabViewItem extends StatelessWidget {
  const TabViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instace;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        FutureBuilder(
          future: controller.fetchAllFeatureProducts(),
          builder: (context, asyncSnapshot) {
            return BrandShowCase();
          },
        ),

        Container(
          height: 600,
          child: GridView.builder(
            scrollDirection: Axis.vertical,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.68,
            ),
            itemCount: 0,
            itemBuilder: (context, index) {
              return VerticalProductWidget(product: ProductModel.empty());
            },
          ),
        ),
      ],
    );
  }
}

class ShowCaseImage extends StatelessWidget {
  const ShowCaseImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 110,
      height: 100,
      decoration: BoxDecoration(
        color: MyColors.lightGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image(image: AssetImage(MyImages.productImage1)),
    );
  }
}

class Items extends StatelessWidget {
  const Items({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(color: MyColors.grey),
      child: Image.asset(
        MyImages.productImage1,
        height: 100,
        width: 100,
        fit: BoxFit.cover,
      ),
    );
  }
}
