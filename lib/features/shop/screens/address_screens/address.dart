import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:getx_ecommerce_app/features/shop/screens/address_screens/add_new_address_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/address_screens/widget/address_card.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          'Addresses',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Container(
          child: Column(children: [AddressCard(isSelected: true)]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(AddNewAddressScreen());
        },
        backgroundColor: MyColors.primary,
        child: Icon(Iconsax.add, color: MyColors.white),
      ),
    );
  }
}
