import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/vertical_product_widget.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/all_product_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';
import 'package:iconsax/iconsax.dart';

class FilterScreen extends StatelessWidget {
  final List<ProductModel> products;
  const FilterScreen({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductController());
    controller.assignProduct(products);
    return Column(
      children: [
        DropdownButtonFormField(
          value: controller.selectedOption.value,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            prefixIcon: Icon(Iconsax.sort),

            hintStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          items: [
            'Name',
            'Lower Price',
            'High Price',
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) {
            if (val != null) {
              controller.sortOption(val);
            }
          },
        ),
        SizedBox(height: 10),
        Obx(
          () => Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.58,
              ),
              itemCount: controller.products.length,
              itemBuilder: (context, index) {
                return VerticalProductWidget(
                  product: controller.products[index],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
