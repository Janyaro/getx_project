import 'dart:io';

import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/Authentication/auth_service.dart';
import 'package:getx_ecommerce_app/Services/FirestoreService/user_service.dart';
import 'package:getx_ecommerce_app/features/authentication/model/user_model.dart';
import 'package:image_picker/image_picker.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();
  final userservice = UserServices();

  Rx<UserModel> usermodel = UserModel.empty().obs;
  RxBool profileloading = false.obs;
  @override
  void onInit() {
    fetchUserDetail();
    super.onInit();
  }

  Future<void> fetchUserDetail() async {
    try {
      UserModel user = await userservice.getUserDetail();
      usermodel.value = user;
    } catch (e) {
      usermodel.value = UserModel.empty();
    } finally {}
  }

  Future<void> uploadUserImage() async {
    // pick image from gallery by using imagepicker
    XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    // convert xfile to file
    if (image == null) return;
    final file = File(image.path);
    // upload file to cloudary
    final response = await userservice.uploadImage(file);
    if (response.statusCode == 200) {
      final data = response.data;
      final imageUrl = data['secure_url'];
      final publicId = data['public_id'];

      await userservice.updateSingleField({
        'profilePicture': imageUrl,
        "publicId": publicId,
      });

      usermodel.value.profilePicture = imageUrl;
      usermodel.value.publicId = publicId;

      usermodel.refresh();

      Get.snackbar('Success', "profile image update successfull");
    }
  }
}
