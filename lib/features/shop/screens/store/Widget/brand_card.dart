import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart' show Iconsax;

class BrandCard extends StatelessWidget {
  final String brandImage;
  final String brandName;
  final String brandProduct;
  final double width;
  final double? height;
  final Border? border;
  final double? imageWidth;
  final double? imageheight;
  final bool? isnetwork;
  final VoidCallback? ontap;
  const BrandCard({
    super.key,
    required this.width,
    required this.brandImage,
    required this.brandName,
    required this.brandProduct,
    this.border,
    this.imageWidth,
    this.imageheight,
    this.height,
    this.isnetwork,
    this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.only(left: 5),
        decoration: BoxDecoration(
          border: border,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            isnetwork == true
                ? Image.network(
                    brandImage,
                    height: imageheight,
                    width: imageWidth,
                  )
                : Image.asset(
                    brandImage,
                    height: imageheight,
                    width: imageWidth,
                  ),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      brandName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Iconsax.verify5, size: 18, color: MyColors.primary),
                  ],
                ),
                const SizedBox(height: 4),
                Text(brandProduct, style: TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
