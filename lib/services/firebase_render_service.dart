import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:path/path.dart';

class FirebaseRenderService {
  /// Upload images to Firebase Storage
  static Future<List<String>> uploadImages(List<File> images) async {
    List<String> urls = [];

    for (var image in images) {
      final fileName = basename(image.path);

      final ref = FirebaseStorage.instance.ref().child("reel_images/$fileName");

      await ref.putFile(image);

      final url = await ref.getDownloadURL();

      urls.add(url);
    }

    return urls;
  }

  /// Trigger cloud render
  static Future<String> renderReel(List<String> imageUrls) async {
    final callable = FirebaseFunctions.instance.httpsCallable('renderReel');

    final result = await callable.call({"images": imageUrls});

    return result.data["videoUrl"];
  }
}
