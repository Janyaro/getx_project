import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/horizantal_product.dart';
import 'package:getx_ecommerce_app/common/Widgets/sections/usectionheading.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/categories_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/category_model.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class SubCategoryScreen extends StatefulWidget {
  final CategoryModel category;
  const SubCategoryScreen({super.key, required this.category});

  @override
  State<SubCategoryScreen> createState() => _SubCategoryScreenState();
}

class _SubCategoryScreenState extends State<SubCategoryScreen> {
  final controller = CategoriesController.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          widget
              .category
              .name, // Use dynamic category name instead of hardcoded 'Sports'
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                future: controller.fetchSubCategoryItems(widget.category.id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text('Error occurred: ${snapshot.error}'),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Text('No subcategories found');
                  }

                  List<CategoryModel> subCategories = snapshot.data!;

                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: subCategories.length,
                    itemBuilder: (context, index) {
                      CategoryModel subCategory = subCategories[index];

                      // Return the FutureBuilder directly without assigning to a variable
                      return FutureBuilder(
                        future: controller.fetchCategoryProducts(
                          subCategory.id,
                        ),
                        builder: (context, productSnapshot) {
                          if (productSnapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Column(
                              children: [
                                SizedBox(height: 20),
                                Center(child: CircularProgressIndicator()),
                                SizedBox(height: 20),
                              ],
                            );
                          } else if (productSnapshot.hasError) {
                            return Column(
                              children: [
                                const SizedBox(height: 20),
                                Center(
                                  child: Text(
                                    'Error: ${productSnapshot.error}',
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                            );
                          } else if (!productSnapshot.hasData ||
                              productSnapshot.data!.isEmpty) {
                            return const SizedBox.shrink(); // Hide if no products
                          }

                          List<ProductModel> products = productSnapshot.data!;

                          return Column(
                            children: [
                              USectionHeading(
                                sectionHeading: subCategory.name,
                                ontapTitle: 'View More',
                                ontap: () {
                                  // Navigate to all products in this subcategory
                                },
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 140,
                                child: ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(width: 20),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: products.length,
                                  itemBuilder: (context, index) {
                                    return HorizantalProduct(
                                      product: products[index],
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
