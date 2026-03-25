import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/brands_list_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/mytabbar.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/store_header_widget.dart';
import 'package:getx_ecommerce_app/features/shop/screens/store/Widget/tab_bar_view_item.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 330,
                pinned: true,
                floating: false,
                automaticallyImplyLeading: false,

                flexibleSpace: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [StoreHeaderWidget(), BrandsListWidget()],
                  ),
                ),
                bottom: MyTabBar(),
              ),
            ];
          },
          body: TabBarView(
            children: [
              TabViewItem(),
              TabViewItem(),
              TabViewItem(),
              TabViewItem(),
            ],
          ),
        ),
      ),
    );
  }
}
