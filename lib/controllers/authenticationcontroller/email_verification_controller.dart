import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/Authentication/auth_service.dart';
import 'package:getx_ecommerce_app/common/screen/success_screen.dart';
import 'package:getx_ecommerce_app/common/snackbar/appsnackbar.dart';

class EmailVerificationController extends GetxController {
  static EmailVerificationController get instance => Get.find();

  final authservice = AuthService();
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    sendEmailVerification();
    _startVerificationCheck();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startVerificationCheck() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      await _checkEmailVerification();
    });
  }

  Future<void> _checkEmailVerification() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      await user.reload(); // Important! This gets latest status
      final updatedUser = FirebaseAuth.instance.currentUser;

      if (updatedUser != null && updatedUser.emailVerified) {
        _timer?.cancel();
        Get.offAll(() => const SuccessScreen());
        AppSnackbar.showSuccess(message: 'Email verified successfully!');
      }
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      await authservice.verifyEmail();
      AppSnackbar.showSuccess(message: 'Verification email sent to your inbox');
    } catch (e) {
      AppSnackbar.showError(message: e.toString());
    }
  }
}
