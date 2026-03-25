import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/apptext.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:lottie/lottie.dart';

class OnboardingAnimation extends StatelessWidget {
  final String animation;
  final String title;
  final String subtitle;
  const OnboardingAnimation({
    super.key,
    required this.animation,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Lottie.asset(animation),
        Text(
          title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          textAlign: TextAlign.center,
          subtitle,

          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
