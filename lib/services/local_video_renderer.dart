import 'dart:io';
import 'package:flutter/services.dart';

class LocalVideoRenderer {
  static const MethodChannel _channel =
      MethodChannel('reelcraft/video_encoder');

  static Future<String?> renderImagesToVideo(List<File> images) async {
    try {
      final List<String> paths = images.map((e) => e.path).toList();

      final String? videoPath = await _channel.invokeMethod(
        'renderVideo',
        {
          "images": paths,
        },
      );

      return videoPath;
    } catch (e) {
      print("Render error: $e");
      return null;
    }
  }
}
