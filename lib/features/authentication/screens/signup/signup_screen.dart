import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_widgets/input_field.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthenticationController());
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
                  SizedBox(height: USizes.spaceBtwSections),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Let’s Get You Registered',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ReuseInputField(
                              controller: controller.firstName,
                              icondata: Icon(Icons.person),
                              hintText: 'First Name',
                              validatorText: 'Enter First Name',
                            ),
                          ),
                          SizedBox(width: USizes.sm),
                          Expanded(
                            child: ReuseInputField(
                              controller: controller.lastName,
                              icondata: Icon(Icons.person),
                              hintText: 'Last Name',
                              validatorText: 'Enter last name',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      ReuseInputField(
                        controller: controller.email,
                        icondata: Icon(Icons.send),
                        hintText: 'Email',
                        validatorText: 'Enter correct Email',
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      ReuseInputField(
                        controller: controller.phoneNumber,
                        icondata: Icon(Icons.phone),
                        hintText: 'Phone',
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      ReuseInputField(
                        controller: controller.password,
                        icondata: Icon(Icons.lock),
                        hintText: 'Password',
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(value: true, onChanged: (va) {}),
                          Text(
                            'I agree to Privacy Policy and Terms of use',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: USizes.spaceBtwItems),
                      Obx(
                        () => ReuseBtn(
                          isloading: controller.isLoading.value,
                          ontap: () {
                            controller.registerUser();
                          },
                          title: 'Sign In',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                  Row(
                    children: [
                      Expanded(child: Divider(indent: 30, endIndent: 5)),
                      Text('Or Sign Up with'),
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
