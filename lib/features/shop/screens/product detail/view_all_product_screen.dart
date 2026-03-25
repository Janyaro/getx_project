import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/common/screen/filter_screen.dart';
import 'package:getx_ecommerce_app/controllers/store_controller/productController/all_product_controller.dart';
import 'package:getx_ecommerce_app/features/shop/models/product_model.dart';

class ViewAllProductScreen extends StatefulWidget {
  final String screenTitle;
  final Future<List<ProductModel>>? futureMethod;
  final Query? query;
  const ViewAllProductScreen({
    super.key,
    this.futureMethod,
    this.query,
    required this.screenTitle,
  });

  @override
  State<ViewAllProductScreen> createState() => _ViewAllProductScreenState();
}

class _ViewAllProductScreenState extends State<ViewAllProductScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          widget.screenTitle,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder(
        future:
            widget.futureMethod ?? controller.fetchProductByQuery(widget.query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Center(child: Text('Error is occuring during code'));
          } else if (!snapshot.hasData) {
            return Center(child: Text('Data nhi aaya'));
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FilterScreen(products: snapshot.data!),
          );
        },
      ),
    );
  }
}
