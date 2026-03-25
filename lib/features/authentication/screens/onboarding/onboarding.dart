import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/onboarding/controller/onboarding_controller.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/onboarding/onboarding_widgets/onboarding_animation.dart';
import 'package:getx_ecommerce_app/utils/constant/apptext.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Stack(
            children: [
              PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePageIndex,
                children: [
                  OnboardingAnimation(
                    animation: MyImages.onboarding1Animation,
                    title: MyText.onboarding1Text,
                    subtitle: MyText.onboarding1subText,
                  ),
                  OnboardingAnimation(
                    animation: MyImages.onboarding2Animation,
                    title: MyText.onboardingText,
                    subtitle: MyText.onboardingsu2bText,
                  ),
                  OnboardingAnimation(
                    animation: MyImages.onboarding2Animation,
                    title: MyText.onboarding1Text,
                    subtitle: MyText.onboarding1subText,
                  ),
                ],
              ),
              Positioned(
                bottom: 0,
                left: MediaQuery.of(context).size.width / 2.3,
                right: MediaQuery.of(context).size.width / 2.3,
                top: MediaQuery.of(context).size.height / 4.2,
                child: SmoothPageIndicator(
                  controller: controller.pageController,
                  onDotClicked: controller.dotNavigateClick,
                  count: 3,
                  effect: ExpandingDotsEffect(dotHeight: 8),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: ReuseBtn(
                  ontap: controller.nextPage,
                  title: controller.currentIndex.value == 1
                      ? "Get Started"
                      : "Next",
                ),
              ),
              Positioned(
                right: 0,
                top: 15,
                child: controller.currentIndex.value == 1
                    ? SizedBox()
                    : TextButton(
                        onPressed: () => controller.skipPage(),
                        child: Text(
                          'Skip',
                          style: TextStyle(color: MyColors.primary),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
