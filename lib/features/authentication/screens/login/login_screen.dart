import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:getx_ecommerce_app/bottom_menu.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/forget/forget_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthenticationController());
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shop Smarter',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Log in to Access Exclusive Deals and Simplify Your Shopping Experience',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                  Column(
                    children: [
                      TextFormField(
                        controller: controller.email,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.email,
                            color: MyColors.darkerGrey,
                          ),
                          hintText: 'Email',
                          contentPadding: EdgeInsets.all(10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: MyColors.grey),
                          ),
                        ),
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      TextFormField(
                        controller: controller.password,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.lock,
                            color: MyColors.darkerGrey,
                          ),
                          hintText: 'password',
                          suffixIcon: Icon(
                            Icons.visibility,
                            color: MyColors.darkerGrey,
                          ),
                          contentPadding: EdgeInsets.all(10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: MyColors.grey),
                          ),
                        ),
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(value: true, onChanged: (va) {}),
                              Text('Remember me'),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              Get.to(ForgetScreen());
                            },
                            child: Text('Forget Password'),
                          ),
                        ],
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      Obx(
                        () => ReuseBtn(
                          isloading: controller.isLoading.value,
                          ontap: () {
                            controller.LoginUser();
                          },
                          title: 'Sign In',
                        ),
                      ),

                      SizedBox(height: USizes.spaceBtwItems),
                      ReuseBtn(
                        ontap: () {
                          Get.to(() => SignupScreen());
                        },
                        title: 'Create an Account',
                        btnColor: MyColors.white,
                        textColor: MyColors.black,
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                  Row(
                    children: [
                      Expanded(child: Divider(indent: 30, endIndent: 5)),
                      Text('Or Sign In with'),
                      Expanded(child: Divider(indent: 5, endIndent: 30)),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: MyColors.grey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(
                            MyImages.facebookIcon,
                            height: USizes.lg,
                            width: USizes.lg,
                          ),
                        ),
                      ),
                      SizedBox(width: USizes.spaceBtwItems),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: MyColors.grey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(
                            MyImages.googleIcon,
                            height: USizes.lg,
                            width: USizes.lg,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
