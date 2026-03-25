import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';
import 'package:lottie/lottie.dart';

class EmailSendScreen extends StatefulWidget {
  const EmailSendScreen({super.key});

  @override
  State<EmailSendScreen> createState() => _EmailSendScreenState();
}

class _EmailSendScreenState extends State<EmailSendScreen> {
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
        child: Column(
          children: [
            Image.asset(MyImages.googleIcon, height: 300),
            Text(
              'Password Reset Email Sent',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(
              'unknownpro@gmail.com',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              textAlign: TextAlign.center,
              'We’ve sent a password reset link to your email. Please check your inbox and follow the instructions to reset your password',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: MyColors.darkGrey,
              ),
            ),
            SizedBox(height: USizes.spaceBtwSections),
            ReuseBtn(ontap: () {}, title: 'Done'),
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
    );
  }
}
