import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/containers/round_container.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:getx_ecommerce_app/utils/constant/images.dart';
import 'package:iconsax/iconsax.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          'My Order',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 16),
          itemBuilder: (context, index) {
            return RoundContainer(
              height: 130,
              width: double.infinity,
              bgcolor: MyColors.grey,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OrderInfo(
                          title: 'Processing',
                          titlefontsize: 20,
                          titleweight: FontWeight.bold,

                          detail: '01 jan 2025',
                          detailfontsize: 14,
                          detailweight: FontWeight.w500,
                          icon: Iconsax.ship5,
                          titleColor: MyColors.primary,
                        ),
                        Spacer(),
                        Icon(Iconsax.arrow_right5),
                      ],
                    ),
                    Spacer(),
                    Row(
                      children: [
                        OrderInfo(
                          title: 'Order',
                          titlefontsize: 14,
                          titleweight: FontWeight.w500,

                          detail: 'GYS324',
                          detailfontsize: 14,
                          detailweight: FontWeight.w500,
                          icon: Iconsax.clipboard,
                          titleColor: MyColors.darkerGrey,
                        ),
                        Spacer(),
                        OrderInfo(
                          title: 'order',
                          titlefontsize: 14,
                          titleweight: FontWeight.bold,

                          detail: '01 jan 2025',
                          detailfontsize: 14,
                          detailweight: FontWeight.w500,
                          icon: Iconsax.calendar,
                          titleColor: MyColors.darkerGrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          itemCount: 6,
        ),
      ),
    );
  }
}

class OrderInfo extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final double? titlefontsize;
  final FontWeight? titleweight;
  final String detail;
  final double? detailfontsize;
  final FontWeight? detailweight;
  final IconData icon;
  const OrderInfo({
    super.key,
    required this.title,
    required this.detail,
    required this.icon,
    required this.titleColor,
    this.titlefontsize,
    this.titleweight,
    this.detailfontsize,
    this.detailweight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 40),
        SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: titlefontsize,
                fontWeight: titleweight,
                color: titleColor,
              ),
            ),
            Text(
              detail,
              style: TextStyle(
                fontSize: detailfontsize,
                fontWeight: detailweight,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
