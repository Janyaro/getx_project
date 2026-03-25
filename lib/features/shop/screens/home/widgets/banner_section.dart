import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/banner_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/widgets/banner_image.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerSection extends StatefulWidget {
  const BannerSection({super.key});

  @override
  State<BannerSection> createState() => _BannerSectionState();
}

class _BannerSectionState extends State<BannerSection> {
  @override
  Widget build(BuildContext context) {
    int currentCarouselIndex = 0;
    final bannerController = Get.put(BannerController());
    return Column(
      children: [
        // Banner Carousel
        Obx(() {
          if (bannerController.isloading.value) {
            return CircularProgressIndicator();
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: CarouselSlider(
              items: bannerController.bannerlist
                  .map((banner) => BannerImage(image: banner.imageUrl))
                  .toList(),
              options: CarouselOptions(
                viewportFraction: 1,
                height: 180,
                autoPlay: true,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentCarouselIndex = index;
                  });
                },
              ),
            ),
          );
        }),
        SizedBox(height: 10),
        // Page Indicator
        SmoothPageIndicator(
          count: bannerController.bannerlist.length,
          effect: const ExpandingDotsEffect(
            dotHeight: 8,
            dotWidth: 8,
            activeDotColor: MyColors.primary,
          ),
          controller: PageController(initialPage: currentCarouselIndex),
          onDotClicked: (index) {
            // Handle dot click if needed
          },
        ),
      ],
    );
  }
}
