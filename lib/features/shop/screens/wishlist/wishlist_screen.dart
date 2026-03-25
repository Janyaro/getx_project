import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/vertical_product_widget.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/favourite_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Wishlist',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: MyColors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Iconsax.add, color: MyColors.black, size: 25),
          ),
        ],
      ),
      body: Obx(
        () => FutureBuilder(
          future: FavouriteController.instance.getFavouriteProduct(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error has been occur '));
            }
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                // // scrollDirection: Axis.vertical,
                // shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.58,
                ),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return VerticalProductWidget(product: snapshot.data![index]);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
