import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/product_controller.dart';
import 'package:getx_ecommerce_app/controllers/userController/user_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/cart_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/banner_section.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/categories_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/header_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/myappbar.dart';
import 'package:getx_ecommerce_app/common/Widgets/product_widget/vertical_product_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/product%20detail/view_all_product_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> imageList = [
    MyImages.homeBanner1,
    MyImages.homeBanner2,
    MyImages.homeBanner3,
    MyImages.homeBanner4,
    MyImages.homeBanner5,
  ];

  int currentCarouselIndex = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final product_controller = Get.put(ProductController());
    final controller = Get.put(UserController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER SECTION
            HeaderWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyAppBar(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: MyColors.white,
                          ),
                        ),
                        Obx(() {
                          if (controller.profileloading.value) {
                            return CircularProgressIndicator();
                          }
                          return Text(
                            controller.usermodel.value.fullName,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w600,
                              color: MyColors.white,
                            ),
                          );
                        }),
                      ],
                    ),
                    action: [
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {
                              Get.to(() => CartScreen());
                            },
                            icon: Icon(
                              Icons.shopping_bag,
                              color: MyColors.white,
                            ),
                          ),
                          Positioned(
                            right: 6,
                            top: 6,
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                              ),
                              child: Center(
                                child: Text(
                                  '2',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: MyColors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    backArrow: false,
                  ),
                  const SizedBox(height: 15),
                  const CategoriesWidget(),
                ],
              ),
            ),
            BannerSection(),
            SizedBox(height: 20),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular Items',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.to(
                            () => ViewAllProductScreen(
                              screenTitle: 'Popular Products',
                              futureMethod: product_controller
                                  .fetchAllFeatureProducts(),
                            ),
                          );
                        },
                        child: Text(
                          'See more',
                          style: TextStyle(color: MyColors.primary),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(() {
                  if (product_controller.isloading.value) {
                    return CircularProgressIndicator();
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.66,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: product_controller.featureList.length,
                      itemBuilder: (context, index) {
                        final product = product_controller.featureList[index];

                        return VerticalProductWidget(product: product);
                      },
                    ),
                  );
                }),
              ],
            ),
            // BOTTOM SPACING ONLY
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
