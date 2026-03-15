import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';

class RenderController {
  Future<String?> renderReel({
    required List<File> images,
    required String music,
  }) async {
    final directory = await getTemporaryDirectory();
    final outputPath = "${directory.path}/reelcraft_output.mp4";

    String imageInputs = "";
    String concatInputs = "";

    for (int i = 0; i < images.length; i++) {
      imageInputs += "-loop 1 -t 3 -i '${images[i].path}' ";
      concatInputs += "[$i:v]";
    }

    final filter = "$concatInputs concat=n=${images.length}:v=1:a=0[outv]";

    final command = """
    $imageInputs
    -i '$music'
    -filter_complex "$filter"
    -map "[outv]"
    -map ${images.length}:a
    -shortest
    -pix_fmt yuv420p
    -c:v libx264
    -preset ultrafast
    '$outputPath'
    """;

    await FFmpegKit.execute(command);

    return outputPath;
  }
}
