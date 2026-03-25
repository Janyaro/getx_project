import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_widgets/input_field.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/change_name_screen.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({super.key});

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add New Address',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            SizedBox(height: 24),

            ReuseInputField(
              icondata: Icon(Iconsax.user),
              hintText: "Name",
              controller: TextEditingController(),
            ),
            SizedBox(height: 16),
            ReuseInputField(
              icondata: Icon(Icons.mobile_friendly),
              hintText: "Phone Number",
              controller: TextEditingController(),
            ),

            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ReuseInputField(
                    icondata: Icon(Iconsax.building_31),
                    hintText: "Phone Number",
                    controller: TextEditingController(),
                  ),
                ),

                SizedBox(width: 10),
                Expanded(
                  child: ReuseInputField(
                    icondata: Icon(Iconsax.code),
                    hintText: "PostCode",
                    controller: TextEditingController(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ReuseInputField(
                    icondata: Icon(Iconsax.building),
                    hintText: "City",
                    controller: TextEditingController(),
                  ),
                ),

                SizedBox(width: 10),
                Expanded(
                  child: ReuseInputField(
                    icondata: Icon(Iconsax.activity),
                    hintText: "State",
                    controller: TextEditingController(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ReuseInputField(
              icondata: Icon(Iconsax.global),
              hintText: 'Country',
              controller: TextEditingController(),
            ),

            SizedBox(height: 16),
            ReuseBtn(ontap: () {}, title: 'Save'),
          ],
        ),
      ),
    );
  }
}
