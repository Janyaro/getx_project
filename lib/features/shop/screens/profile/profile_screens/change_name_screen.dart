import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:getx_ecommerce_app/common/Widgets/reuse_btn.dart';
import 'package:getx_ecommerce_app/controllers/userController/change_name_controller.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_widgets/input_field.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';
import 'package:iconsax/iconsax.dart';

class ChangeNameScreen extends StatefulWidget {
  const ChangeNameScreen({super.key});

  @override
  State<ChangeNameScreen> createState() => _ChangeNameScreenState();
}

class _ChangeNameScreenState extends State<ChangeNameScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChangeNameController());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Change Name',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        automaticallyImplyLeading: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              Text(
                'Update your name to keep your profile accurate and personalized',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: MyColors.darkGrey,
                ),
              ),
              SizedBox(height: 20),

              SizedBox(height: 16),
              ReuseInputField(
                icondata: Icon(Iconsax.profile),
                hintText: 'First Name',
                controller: controller.firstNameController,
              ),
              SizedBox(height: 16),
              ReuseInputField(
                icondata: Icon(Iconsax.profile),
                hintText: 'Last Name',
                controller: controller.lastNameController,
              ),

              SizedBox(height: 20),
              Obx(
                () => ReuseBtn(
                  isloading: controller.isloading.value,
                  ontap: () {
                    controller.updatePartialData();
                  },
                  title: 'Save',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class ReuseTextFormField extends StatelessWidget {
//   final String hintText;
//   final Widget? suffixIcon;
//   final Widget? prefixIcon;
//   final VoidCallback? suffixGuester;
//   const ReuseTextFormField({
//     super.key,
//     required this.hintText,
//     this.suffixIcon,
//     this.prefixIcon,
//     this.suffixGuester,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       decoration: InputDecoration(
//         hintText: hintText,
//         contentPadding: EdgeInsets.all(12),
//         border: OutlineInputBorder(),
//       ),
//     );
//   }
// }
