import 'dart:io';
import 'package:dio/dio.dart';
import 'package:getx_ecommerce_app/utils/keys/cloudary_key.dart';

class CloudinaryService {
  final dio = Dio();

  Future<Response> uploadImage(File image, String folder) async {
    final formData = FormData.fromMap({
      'upload_preset': CloudaryKey.presetName,
      'folder': folder,
      'file': await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      ),
    });

    final api = Uri.parse(
      'https://api.cloudinary.com/v1_1/${CloudaryKey.cloudName}/image/upload',
    );

    return await dio.post(api.toString(), data: formData);
  }
}
