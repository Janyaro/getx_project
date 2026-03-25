import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/Favourite_Icon/favourite_icon.dart';
import 'package:getx_ecommerce_app/common/Widgets/chip/mychip.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/discount_badge.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/image_controller.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/product_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/checkout_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/myappbar.dart';
import 'package:getx_ecommerce_app/features/shop/screens/product%20detail/widgets/product_bottom_navigation.dart';
import 'package:getx_ecommerce_app/features/shop/screens/product%20detail/widgets/variation_widget.dart';
import 'package:getx_ecommerce_app/main.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/enums.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ImageController());
    List<String> image = controller.getAllImage(widget.product);
    final product_controller = ProductController.instace;
    String? salePercentage = product_controller.calculateCellPercentage(
      widget.product.price,
      widget.product.salePrice,
    );
    final productPrice = product_controller.getProductPrice(widget.product);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Obx(() {
                  final image = controller.selectedImage.value;
                  if (image.isEmpty) {
                    return Container(
                      width: 400,
                      height: 400,
                      color: Colors.grey[300],
                      child: const Center(child: Text('No image available')),
                    );
                  }
                  return Container(
                    width: 400,
                    height: 400,
                    child: InkWell(
                      onTap: () => controller.largeImage(image),
                      child: CachedNetworkImage(
                        imageUrl: image,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: MyColors.primary,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.error, size: 50),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                Positioned(
                  bottom: 4,
                  right: 0,
                  left: 0,
                  child: SizedBox(
                    height: 100,
                    child: ListView.separated(
                      separatorBuilder: (context, index) => SizedBox(width: 20),
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,

                      itemBuilder: (context, index) {
                        return Obx(() {
                          bool isSelected =
                              controller.selectedImage.value == image[index];
                          return InkWell(
                            onTap: () =>
                                controller.selectedImage.value = image[index],
                            child: Container(
                              width: 80,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected
                                      ? MyColors.primary
                                      : Colors.transparent,
                                  width: 3,
                                ),
                              ),
                              child: Center(child: Image.network(image[index])),
                            ),
                          );
                        });
                      },
                      itemCount: image.length,
                    ),
                  ),
                ),
                MyAppBar(
                  action: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: MyColors.darkGrey,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: FavouriteIcon(productId: widget.product.id),
                      ),
                    ),
                  ],
                  backArrow: true,
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (salePercentage != null) ...[
                            discountBadge(text: salePercentage),
                            SizedBox(width: 10),
                          ],

                          Text(
                            '\$${productPrice}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 34,
                            ),
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Iconsax.share4, size: 25),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        widget.product.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 24,
                          color: MyColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'Stock',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            widget.product.stock > 0
                                ? '\t In Stock'
                                : '\t Out of Stock',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 14),
                      Row(
                        children: [
                          Image.asset(
                            widget.product.brand!.image,
                            width: 40,
                            height: 40,
                          ),
                          SizedBox(width: 10),
                          Text(
                            widget.product.brand!.name,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Iconsax.verify5, size: 22, color: Colors.blue),
                        ],
                      ),
                    ],
                  ),

                  // SizedBox(height: 14),
                  SizedBox(height: 10),
                  VariationWidget(product: widget.product),
                  SizedBox(height: 16),
                  ReuseBtn(
                    ontap: () {
                      Get.to(() => CheckoutScreen());
                    },
                    title: 'CheckOut',
                  ),
                  SizedBox(height: 16),

                  Text(
                    'Description',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                  ReadMoreText(
                    widget.product.description.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimExpandedText: 'less',
                    trimCollapsedText: 'See more',
                    lessStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: MyColors.primary,
                    ),
                    moreStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: MyColors.primary,
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ProductbottomNavigation(),
    );
  }
}
