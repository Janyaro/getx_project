import 'package:flutter/material.dart';

class BannerImage extends StatelessWidget {
  final String image;

  const BannerImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(image, fit: BoxFit.cover, width: double.infinity),
    );
  }
}
