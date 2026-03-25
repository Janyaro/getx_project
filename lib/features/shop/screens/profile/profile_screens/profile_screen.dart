import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/controllers/userController/user_controller.dart';
import 'package:getx_ecommerce_app/features/order/order_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/address_screens/address.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/cart_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/edit_profile_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final usercontroller = UserController.instance;
    final controller = Get.put(AuthenticationController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 270,
              decoration: BoxDecoration(),
              child: Stack(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 220,
                        decoration: BoxDecoration(
                          color: MyColors.primary,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(70),
                            bottomRight: Radius.circular(70),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: MyColors.white.withValues(alpha: 0.3),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit, color: MyColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() {
                    return ProfileDetailWidget(
                      title: usercontroller.usermodel.value.fullName,
                      subtitle: usercontroller.usermodel.value.email,
                      subtitleColor: MyColors.black,
                      trailingItem: IconButton(
                        onPressed: () {
                          Get.to(EditProfileScreen());
                        },
                        icon: Icon(Iconsax.edit),
                      ),
                    );
                  }),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Account Setting',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  ProfileDetailWidget(
                    ontap: () => Get.to(() => AddressScreen()),
                    leadingItem: Icon(
                      Iconsax.home,
                      size: 30,
                      color: MyColors.primary,
                    ),
                    title: 'My Address',
                    subtitle: 'Address 124 mujha',
                  ),
                  SizedBox(height: 10),
                  ProfileDetailWidget(
                    ontap: () => Get.to(() => CartScreen()),
                    leadingItem: Icon(
                      Iconsax.shopping_bag,
                      size: 30,
                      color: MyColors.primary,
                    ),
                    title: 'My Cart',
                    subtitle: 'Add, remove products and move to checkout',
                  ),
                  SizedBox(height: 10),
                  ProfileDetailWidget(
                    ontap: () {
                      Get.to(() => OrderScreen());
                    },
                    leadingItem: Icon(
                      Iconsax.shop,
                      size: 30,
                      color: MyColors.primary,
                    ),
                    title: 'My Order',
                    subtitle: 'In-progress and Completed Orders',
                  ),
                  SizedBox(height: 16),
                  Obx(
                    () => ReuseBtn(
                      isloading:
                          controller.isLoading.value, // Show loading indicator
                      ontap: () {
                        controller
                            .logoutUser(); // Call the corrected method name
                      },
                      title: 'LogOut',
                      btnColor: Colors.red, // Optional: make logout button red
                    ),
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

class ProfileDetailWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailingItem;
  final Widget? leadingItem;
  final Color? subtitleColor;
  final VoidCallback? ontap;
  const ProfileDetailWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailingItem,
    this.leadingItem,
    this.subtitleColor,
    this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: ListTile(
        leading: leadingItem,
        title: Text(
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: MyColors.black,
          ),
        ),
        subtitle: Text(
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          subtitle,
          style: TextStyle(fontSize: 18, color: subtitleColor),
        ),
        trailing: trailingItem,
      ),
    );
  }
}
