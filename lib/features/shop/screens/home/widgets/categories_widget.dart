import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/categories_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/category_model.dart';
import 'package:getx_ecommerce_app/features/shop/screens/sub_category/sub_category_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CategoriesController.instance;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular Categories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: MyColors.white,
            ),
          ),
          const SizedBox(height: 12),
          Obx(() {
            if (controller.isCategoryLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final categories = controller.featureCategories;

            if (categories.isEmpty) {
              return Text(
                'Category is empty',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: MyColors.white,
                ),
              );
            }

            return SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return InkWell(
                    onTap: () =>
                        Get.to(() => SubCategoryScreen(category: category)),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: MyColors.white, width: 2),
                            shape: BoxShape.circle,
                          ),
                          child: Image.network(
                            category.image,
                            width: 40,
                            height: 40,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(
                          width: 80,
                          child: Text(
                            category.name,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
