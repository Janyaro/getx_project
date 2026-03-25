import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';

class RoundCircularImage extends StatelessWidget {
  final String imagae;
  final double? height;
  final double? width;
  final Color? bgcolor;
  final bool? isnetwork;
  const RoundCircularImage({
    super.key,
    required this.imagae,
    this.height,
    this.width,
    this.bgcolor,
    this.isnetwork,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: MyColors.grey,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: isnetwork != null
            ? Image.network(imagae, height: 50, fit: BoxFit.contain)
            : Image.asset(imagae, height: 50, fit: BoxFit.contain),
      ),
    );
  }
}
