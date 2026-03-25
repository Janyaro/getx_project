import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/categories_controller.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class MyTabBar extends StatelessWidget implements PreferredSizeWidget {
  const MyTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoriesController());
    return Material(
      color: MyColors.white,

      child: TabBar(
        isScrollable: true,
        labelColor: MyColors.primary,
        unselectedLabelColor: MyColors.darkGrey,
        tabs: controller.featureCategories
            .map((doc) => Text(doc.name, style: TextStyle(fontSize: 18)))
            .toList(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
