import 'dart:io';
import 'package:image_gallery_saver/image_gallery_saver.dart';

class ExportService {
  static Future<bool> saveVideo(String videoPath) async {
    final file = File(videoPath);

    final result = await ImageGallerySaver.saveFile(
      file.path,
      isReturnPathOfIOS: true,
    );

    return result['isSuccess'] ?? false;
  }
}
import 'package:share_plus/share_plus.dart';

class ExportService {

  static Future<bool> saveVideo(String videoPath) async {

    final file = File(videoPath);

    final result = await ImageGallerySaver.saveFile(
      file.path,
      isReturnPathOfIOS: true,
    );

    return result['isSuccess'] ?? false;
  }

  static Future<void> shareVideo(String videoPath) async {

    await Share.shareXFiles(
      [XFile(videoPath)],
      text: 'Created with ReelCraft 🎬',
    );

  }

}