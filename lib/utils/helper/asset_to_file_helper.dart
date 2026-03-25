import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class AssetToFileHelper {
  Future<File> assetToFile(String assetPath, String folderName) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}/$folderName/${assetPath.split("/").last}',
      );
      await file.create(recursive: true);
      await file.writeAsBytes(byteData.buffer.asUint8List());
      return file;
    } catch (e) {
      print("Asset to file conversion failed: $e");
      rethrow; // Throw so the caller knows it failed
    }
  }
}
