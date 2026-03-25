import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart' as dio;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:getx_ecommerce_app/Services/Authentication/auth_service.dart';
import 'package:getx_ecommerce_app/Services/cloudnary_service/cloudinary_service.dart';
import 'package:getx_ecommerce_app/features/authentication/model/user_model.dart';
import 'package:getx_ecommerce_app/utils/keys/cloudary_key.dart';
import 'package:image_picker/image_picker.dart';

class UserServices {
  final firestore = FirebaseFirestore.instance;
  final String collection = 'User';
  final authservice = AuthService();
  User get currentUser => authservice.auth.currentUser!;
  final cloudinaryService = CloudinaryService();

  Future<void> saveUserInfo(UserModel user) async {
    try {
      await firestore.collection(collection).doc(user.id).set(user.toJson());
    } catch (e) {
      throw Exception('Failed to save user information: $e');
    }
  }

  Future<UserModel> getUserDetail() async {
    try {
      final userSnapshot = await firestore
          .collection(collection)
          .doc(currentUser.uid)
          .get();
      if (userSnapshot.exists) {
        UserModel user = UserModel.fromSnapshot(userSnapshot);
        return user;
      } else {
        return UserModel.empty();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> updateSingleField(Map<String, dynamic> map) async {
    try {
      await firestore.collection(collection).doc(currentUser.uid).update(map);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<dio.Response> uploadImage(File image) async {
    dio.Response response = await cloudinaryService.uploadImage(
      image,
      CloudaryKey.profileFolder,
    );
    return response;
  }
}
