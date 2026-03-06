import 'dart:convert';
import 'package:http/http.dart' as http;

class AIDirectorService {
  static const String functionUrl =
      "https://us-central1-reelcraft-529fd.cloudfunctions.net/generateReelStructure";

  static Future<List<dynamic>> generateScenes(String script) async {
    final response = await http.post(
      Uri.parse(functionUrl),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "script": script,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["scenes"] != null) {
        return data["scenes"];
      }

      return [];
    } else {
      throw Exception("AI Director failed: ${response.body}");
    }
  }
}
