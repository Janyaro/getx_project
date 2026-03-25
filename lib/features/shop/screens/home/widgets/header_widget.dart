import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

// Add this clipper class
class StoreHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();

    // Start from top left
    path.lineTo(0, size.height - 40);

    // First curve (left side)
    var firstControlPoint = Offset(size.width * 0.3, size.height);
    var firstEndPoint = Offset(size.width * 0.5, size.height - 20);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    // Second curve (right side)
    var secondControlPoint = Offset(size.width * 0.7, size.height - 40);
    var secondEndPoint = Offset(size.width, size.height - 20);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    // Complete the path
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class HeaderWidget extends StatelessWidget {
  final Widget child;
  const HeaderWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 340,
      child: Stack(
        children: [
          // Replace the Container with ClipPath
          ClipPath(
            clipper: StoreHeaderClipper(), // ← Use the clipper here
            child: Container(
              height: 320,
              width: double.infinity,
              color: MyColors
                  .primary, // ← Use color instead of decoration with borderRadius
              child: Stack(
                children: [
                  Positioned(
                    top: -140,
                    right: -160,
                    child: Container(
                      height: 320,
                      width: 320,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: MyColors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    right: -160,
                    child: Container(
                      height: 320,
                      width: 320,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: MyColors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  child,
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 13,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  fillColor: MyColors.white,
                  filled: true,
                  hintText:
                      'Search in Store', // Changed from 'Email' to 'Search in Store'
                  prefixIcon: Icon(
                    Icons.search,
                  ), // Changed from suffixIcon to prefixIcon
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
