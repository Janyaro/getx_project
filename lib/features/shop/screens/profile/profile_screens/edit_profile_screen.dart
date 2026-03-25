import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/controllers/userController/change_name_controller.dart';
import 'package:getx_ecommerce_app/controllers/userController/user_controller.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/change_name_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/widget/edit_value_widget.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          'Edit',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            SizedBox(height: 10),
            SizedBox(
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: 80,
                    top: 20,
                    child: CircleAvatar(
                      radius: 90,
                      backgroundColor: MyColors.black,
                      child: ClipOval(
                        child: Obx(() {
                          return controller
                                  .usermodel
                                  .value
                                  .profilePicture
                                  .isNotEmpty
                              ? Image.network(
                                  controller.usermodel.value.profilePicture,
                                  width: 180,
                                  height: 180,
                                  fit: BoxFit.cover,
                                )
                              : Image.asset(
                                  MyImages.profileLogo,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                );
                        }),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () => controller.uploadUserImage(),
                      icon: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: MyColors.white.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.edit, color: MyColors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(thickness: 2),
            Text(
              'Account Setting',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            EditValueInput(
              title: 'Name',
              value: controller.usermodel.value.fullName,
              ontap: () {
                Get.to(() => ChangeNameScreen());
              },
            ),
            EditValueInput(
              title: 'Username',
              value: controller.usermodel.value.firstName,
              ontap: () {},
            ),
            SizedBox(height: 10),
            Divider(thickness: 2),
            Text(
              'profile Setting',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            EditValueInput(
              title: 'User ID',
              value: controller.usermodel.value.id,
              ontap: () {},
            ),
            EditValueInput(
              title: 'Email',
              value: controller.usermodel.value.email,
              ontap: () {},
            ),

            EditValueInput(
              title: 'phone Number',
              value: controller.usermodel.value.phoneNumber,
              ontap: () {},
            ),
            EditValueInput(title: 'Gender', value: 'male', ontap: () {}),
            Divider(thickness: 2),
            Center(
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'Close Account',
                  style: TextStyle(fontSize: 22, color: MyColors.error),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
