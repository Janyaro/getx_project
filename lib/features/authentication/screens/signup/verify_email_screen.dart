import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/login/login_screen.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String email;
  const VerifyEmailScreen({super.key, required this.email});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyActions: false,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.close)),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(MyImages.googleIcon, height: 300),
              Text(
                'Verify your email address!',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Text(
                widget.email,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                textAlign: TextAlign.center,
                'We’ve sent a verification link to your email. Please check your inbox and click the link to verify your account',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: MyColors.darkGrey,
                ),
              ),
              SizedBox(height: USizes.spaceBtwSections),
              ReuseBtn(
                ontap: () {
                  Get.offAll(LoginScreen());
                },
                title: 'Done',
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Resend Email',
                  style: TextStyle(color: MyColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
