import 'package:flutter/material.dart';

class CircularContainer extends StatelessWidget {
  final String image;
  const CircularContainer({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.amberAccent,
      ),
      child: Image.asset(image),
    );
    ;
  }
}
