import 'package:file_picker/file_picker.dart';

class MediaImportService {
  static Future<List<String>> pickMedia() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.media,
    );

    if (result == null) {
      return [];
    }

    return result.paths.whereType<String>().toList();
  }
}
