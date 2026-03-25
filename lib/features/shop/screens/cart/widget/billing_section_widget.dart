import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/detail_row.dart';

class BillingSectionWidget extends StatelessWidget {
  const BillingSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DetailRow(
          title: 'Subtotal',
          value: '\$1234',
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 8),
        DetailRow(
          title: 'Shippong fee',
          value: '\$1234',
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 8),
        DetailRow(
          title: 'tax fee',
          value: '\$1234',
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 8),
        DetailRow(
          title: 'Order Total',
          value: '\$1234',
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ],
    );
  }
}
