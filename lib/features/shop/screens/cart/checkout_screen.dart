import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/containers/round_container.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/common/Widgets/sections/usectionheading.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/billing_section_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/detail_row.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/payment_billing_section.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/widget/promo_textfield.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Review',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 300,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return CheckOutItem();
                  },
                ),
              ),
              SizedBox(height: 10),
              PromoTextField(),
              SizedBox(height: 8),
              RoundContainer(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 8.0,
                      right: 8.0,
                      top: 8.0,
                    ),
                    child: Column(
                      children: [
                        BillingSectionWidget(),

                        Divider(thickness: 3),
                        PaymentBillingSection(),
                        Divider(thickness: 3),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            USectionHeading(
                              sectionHeading: 'Shipping Address',
                              ontapTitle: 'Change',
                              ontap: () {},
                            ),
                            Text(
                              'Unknown Pro',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.call),
                                Text(
                                  '+92 3132773983',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.person),
                                Flexible(
                                  child: Text(
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    '+House No.295, Hyderabad, Sindh, Pakistan',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 16),
        child: ReuseBtn(ontap: () {}, title: 'CheckOut'),
      ),
    );
  }
}
