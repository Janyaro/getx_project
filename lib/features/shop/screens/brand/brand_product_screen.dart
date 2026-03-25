import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/screen/filter_screen.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/brands_controller.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/product_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/brand_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brand_card.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class BrandProductScreen extends StatefulWidget {
  final String brandTitle;
  final BrandModel brand;
  const BrandProductScreen({
    super.key,
    required this.brandTitle,
    required this.brand,
  });

  @override
  State<BrandProductScreen> createState() => _BrandProductScreenState();
}

class _BrandProductScreenState extends State<BrandProductScreen> {
  @override
  Widget build(BuildContext context) {
    final productcontroller = ProductController.instace;
    final brandController = BrandsController.instance;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          widget.brandTitle,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            BrandCard(
              width: double.infinity,
              height: 80,
              isnetwork: true,
              brandImage: widget.brand.image,
              imageWidth: 50,
              imageheight: 50,
              brandName: widget.brand.name,
              brandProduct: '${widget.brand.productsCount} products',
              border: Border.all(color: MyColors.darkGrey, width: 2),
            ),
            SizedBox(height: 60),
            FutureBuilder(
              future: brandController.getBrandProduct(widget.brand.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error has been occur in the code '),
                  );
                }
                return Expanded(child: FilterScreen(products: snapshot.data!));
              },
            ),
          ],
        ),
      ),
    );
  }
}
