import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/forget/forget_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/login/login_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/onboarding/onboarding.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/signup_screen.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/signup/verify_email_screen.dart';
import 'package:getx_ecommerce_app/features/order/order_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/address_screens/address.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/cart_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/cart/checkout_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/edit_profile_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/profile/profile_screens/profile_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/store_screen.dart';
import 'package:getx_ecommerce_app/features/shop/screens/wishlist/wishlist_screen.dart';
import 'package:getx_ecommerce_app/routes/routes.dart';

class UAppRoutes {
  static final screens = [
    GetPage(name: URoutes.store, page: () => const StoreScreen()),
    GetPage(name: URoutes.wishlist, page: () => const WishlistScreen()),
    GetPage(name: URoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: URoutes.order, page: () => const OrderScreen()),
    GetPage(name: URoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: URoutes.cart, page: () => const CartScreen()),
    GetPage(name: URoutes.editProfile, page: () => const EditProfileScreen()),
    GetPage(name: URoutes.userAddress, page: () => const AddressScreen()),
    GetPage(name: URoutes.signup, page: () => const SignupScreen()),
    GetPage(
      name: URoutes.verifyEmail,
      page: () => const VerifyEmailScreen(email: ''),
    ),
    GetPage(name: URoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: URoutes.forgetPassword, page: () => const ForgetScreen()),
    GetPage(name: URoutes.onBoarding, page: () => const OnboardingScreen()),
  ];
}
