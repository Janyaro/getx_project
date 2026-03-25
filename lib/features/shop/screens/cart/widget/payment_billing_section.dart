import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/sections/usectionheading.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class PaymentBillingSection extends StatelessWidget {
  const PaymentBillingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        USectionHeading(
          sectionHeading: 'Payment Method',
          ontapTitle: 'change',
          ontap: () {},
        ),
        Row(
          children: [
            Image.asset(MyImages.googleIcon, height: 60, width: 60),
            SizedBox(width: 20),
            Text(
              'Google Play',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
