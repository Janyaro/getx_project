import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/Favourite_Icon/favourite_icon.dart';
import 'package:getx_ecommerce_app/common/Widgets/containers/round_container.dart';
import 'package:getx_ecommerce_app/features/shop/models/category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/round_circular_image.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';

class HorizantalProduct extends StatelessWidget {
  final ProductModel product;
  const HorizantalProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: 320,
      child: RoundContainer(
        bgcolor: MyColors.darkGrey.withValues(
          alpha: 0.3,
        ), // ← Removed redundant width/height
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            RoundContainer(
              height: 120,
              width: 120,
              child: Stack(
                children: [
                  RoundCircularImage(
                    isnetwork: true,
                    bgcolor: MyColors.white,
                    height: 120,
                    imagae: product.thumbnail, // ← Fixed typo
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 45,
                      height: 26,
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Text(
                          '12%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () {},
                      icon: FavouriteIcon(productId: product.id),
                      padding: EdgeInsets.zero,
                      // Removed constraints or set proper ones
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // Product details section
            Expanded(
              // ← Changed from SizedBox to Expanded
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          product.title,
                          style: TextStyle(fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Apple',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const Icon(Iconsax.verify, color: MyColors.primary),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween, // ← Fixed
                    children: [
                      const Text(
                        '\$98',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: MyColors.primary,
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Iconsax.add,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
