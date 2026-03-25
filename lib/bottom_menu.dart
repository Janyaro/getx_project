import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/features/shop/screens/home/home_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/profile_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/store_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/wishlist/wishlist_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class BottomMenu extends StatelessWidget {
  const BottomMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationcontroller = Get.put(NavigationController());
    return Scaffold(
      body: Obx(
        () => navigationcontroller
            .screens[navigationcontroller.currentIndex.value],
      ),

      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          backgroundColor: MyColors.white,
          indicatorColor: MyColors.black.withValues(alpha: 0.1),
          selectedIndex: navigationcontroller.currentIndex.value,
          onDestinationSelected: (value) =>
              navigationcontroller.changeIndex(value),

          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(icon: Icon(Iconsax.heart), label: 'Wishlist'),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  RxInt currentIndex = 0.obs;

  void changeIndex(int value) {
    currentIndex.value = value;
  }

  List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];
}
