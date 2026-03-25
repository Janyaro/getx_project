import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:getx_ecommerce_app/utils/constant/sizes.dart';
import 'package:lottie/lottie.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyActions: false),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Image.asset(MyImages.successfulPaymentIcon, height: 300),
            Text(
              textAlign: TextAlign.center,
              'Your account successfully created',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            Text(
              textAlign: TextAlign.center,
              'Congratulations! Your account has been successfully created. You can now explore all the amazing features, start personalizing your experience, and enjoy seamless access to our services. Let’s get started!',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: MyColors.darkGrey,
              ),
            ),
            SizedBox(height: USizes.spaceBtwSections),
            ReuseBtn(ontap: () {}, title: 'Continue'),
          ],
        ),
      ),
    );
  }
}
