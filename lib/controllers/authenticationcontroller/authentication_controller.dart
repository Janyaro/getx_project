import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_ecommerce_app/Services/Authentication/auth_service.dart';
import 'package:getx_ecommerce_app/Services/FirestoreService/user_service.dart';
import 'package:getx_ecommerce_app/bottom_menu.dart';
import 'package:getx_ecommerce_app/features/authentication/model/user_model.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/login/login_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/verify_email_screen.dart';

class AuthenticationController extends GetxController {
  static AuthenticationController get instance => Get.find();

  final authservice = AuthService();
  final UserInfo = UserServices();

  // variables
  final formKey = GlobalKey<FormState>();
  final firstName = TextEditingController();
  final password = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final imageUrl = ''.obs; // Made it observable if you need to update

  RxBool isLoading = false.obs;
  @override
  void onReady() {
    super.onReady();
    // CategoriesServices().uploadCategories(UDummyData.categories);
    // BannerService().uploadBanners(UDummyData.banner);
    // Get.put(ProductService()).uploadProducts(UDummyDaprta.products);
    // Get.put(CategoriesServices()).uploadBrandCategory(UDummyData.brandCategory);
    // Get.put(
    //   CategoriesServices(),
    // ).uploadProductCategory(UDummyData.productCategory);
  }

  // loading method
  void toggleLoading(bool value) {
    isLoading.value = value;
  }

  // register user and save user information into user database
  Future<void> registerUser() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      toggleLoading(true);

      final userCredential = await authservice.RegisterUser(
        email.text.trim(),
        password.text.trim(),
      );

      // Check if user creation was successful
      if (userCredential?.user == null) {
        throw Exception('User registration failed');
      }

      UserModel usermodel = UserModel(
        id: userCredential!.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: username.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: imageUrl.value,
      );

      await UserInfo.saveUserInfo(usermodel);

      // Show success message
      Get.snackbar(
        'Success',
        'Registration successful!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate to home screen or login screen
      Get.offAll(() => VerifyEmailScreen(email: email.text.trim()));
    } catch (e) {
      // Show error message to user
      Get.snackbar(
        'Registration Failed',
        e.toString().replaceAll('Exception:', '').trim(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      toggleLoading(false);
    }
  }

  Future<void> LoginUser() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      toggleLoading(true);
      await authservice.loginUser(email.text.trim(), password.text.trim());

      Get.offAll(() => BottomMenu());
      await GetStorage.init(UserInfo.currentUser.uid).then((val) {
        Get.snackbar(
          'Success',
          'Local database created successfully! ',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      });
      Get.snackbar(
        'Success',
        'Registration successful! ',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      toggleLoading(false);
      Get.snackbar(
        e.toString(),
        e.toString().replaceAll('Exception:', '').trim(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      toggleLoading(false);
    }
  }

  Future<void> logoutUser() async {
    // Renamed to camelCase
    try {
      toggleLoading(true); // Show loading indicator

      await authservice.logoutUser();

      // Clear any stored user data if needed
      // Clear text controllers if needed

      Get.snackbar(
        'Success',
        'Logged out successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate to login screen and remove all previous routes
      Get.offAll(() => LoginScreen());
    } catch (e) {
      Get.snackbar(
        'Logout Failed',
        e.toString().replaceAll('Exception:', '').trim(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      toggleLoading(false); // Hide loading indicator
    }
  }

  // Dispose controllers to prevent memory leaks
  @override
  void onClose() {
    firstName.dispose();
    password.dispose();
    lastName.dispose();
    username.dispose();
    email.dispose();
    phoneNumber.dispose();
    super.onClose();
  }
}
