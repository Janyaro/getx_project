import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/common/Widgets/chip/mychip.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/variation_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/enums.dart';

class VariationWidget extends StatelessWidget {
  final ProductModel product;
  const VariationWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VariationController());

    return Column(
      children: [
        // Show variation info only for variable products (not single)
        if (product.productType == ProductType.variable.toString() &&
            product.salePrice > 0) ...[
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: MyColors.darkerGrey, width: 2),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        'Variation:',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Price: ',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '\$${product.price.toString()}',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: MyColors.primary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'Stock: ',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                product.stock > 0
                                    ? '${product.stock} in stock'
                                    : 'Out of Stock',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: product.stock > 0
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    product.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
        ],

        // Attributes selection section
        if (product.productAttributes != null &&
            product.productAttributes!.isNotEmpty)
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: product.productAttributes!.map((attributes) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attributes.name.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      SizedBox(height: 8),
                      if (attributes.values != null &&
                          attributes.values!.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: attributes.values!.map((attributesValue) {
                            // FIXED: Typo in selectedAttributes
                            bool isSelected =
                                controller.selectedAttributies[attributes
                                    .name] ==
                                attributesValue;

                            // FIXED: Added null check for productVariations
                            final available = product.productVariations != null
                                ? controller
                                      .getAvailableAttributeValues(
                                        product.productVariations!,
                                        attributes.name!,
                                      )
                                      .contains(attributesValue)
                                : false;

                            return Mychip(
                              text: attributesValue,
                              isSelected: isSelected,
                              // FIXED: Simplified onTap logic
                              ontap: available
                                  ? (isCurrentlySelected) {
                                      controller.onAttributesSelected(
                                        product,
                                        attributes.name!,
                                        attributesValue,
                                      );
                                    }
                                  : null,
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
