import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/FirestoreService/user_service.dart';
import 'package:getx_ecommerce_app/bottom_menu.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class ChangeNameController extends GetxController {
  static ChangeNameController get instace => Get.find();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool isloading = false.obs;

  void changeLoading(bool value) {
    isloading.value = value;
  }

  final authenticationController = AuthenticationController.instance;
  Future<void> updatePartialData() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    try {
      Map<String, dynamic> userData = {
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
      };

      changeLoading(true);
      await UserServices().updateSingleField(userData);
      Get.offAll(BottomMenu());
      authenticationController.toggleLoading(false);
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: MyColors.error);

      authenticationController.toggleLoading(false);
    }
  }
}
