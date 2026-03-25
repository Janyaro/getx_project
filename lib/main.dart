import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_ecommerce_app/Services/store_services/categories_services.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/controllers/authenticationcontroller/authentication_controller.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/categories_controller.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/favourite_controller.dart';
import 'package:getx_ecommerce_app/features/authentication/screens/onboarding/onboarding.dart';
import 'package:getx_ecommerce_app/firebase_options.dart';
import 'package:getx_ecommerce_app/routes/app_routes.dart';
import 'package:getx_ecommerce_app/utils/theme/theme.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase first
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize GetStorage
  await GetStorage.init();

  // Register core services first
  Get.put(CloudinaryService(), permanent: true);
  Get.put(CategoriesServices(), permanent: true);

  // Register AuthenticationController BEFORE any controllers that depend on it
  Get.put(AuthenticationController(), permanent: true);

  // Now register controllers that might depend on AuthenticationController
  Get.put(CategoriesController(), permanent: true);
  Get.put(FavouriteController(), permanent: true); // Add this

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: MyTheme.lightTheme,
      darkTheme: MyTheme.darkTheme,
      getPages: UAppRoutes.screens,
      home: OnboardingScreen(),
    );
  }
}
