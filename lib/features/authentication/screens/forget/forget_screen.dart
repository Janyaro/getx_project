import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/forget/email_send_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_widgets/input_field.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class ForgetScreen extends StatefulWidget {
  const ForgetScreen({super.key});

  @override
  State<ForgetScreen> createState() => _ForgetScreenState();
}

class _ForgetScreenState extends State<ForgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Forget Password',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: USizes.spaceBtwItems),
            Text(
              'No worries! Enter your registered email address, and we’ll help you reset your password',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: MyColors.darkGrey,
              ),
            ),
            SizedBox(height: USizes.spaceBtwSections),
            ReuseInputField(
              icondata: Icon(Icons.send),
              hintText: 'Email',
              controller: TextEditingController(),
            ),
            SizedBox(height: USizes.spaceBtwItems),
            ReuseBtn(
              ontap: () {
                Get.off(EmailSendScreen());
              },
              title: 'Submit',
            ),
          ],
        ),
      ),
    );
  }
}
