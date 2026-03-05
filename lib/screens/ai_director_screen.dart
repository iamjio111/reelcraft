import 'dart:io';
import 'package:flutter/material.dart';
import 'caption_style_screen.dart';

class AIDirectorScreen extends StatelessWidget {
  final List<File> images;
  final String script;
  final String music;

  const AIDirectorScreen({
    super.key,
    required this.images,
    required this.script,
    required this.music,
  });

  /// AI Caption Generator (Main Caption)
  String generateCaption(String script) {
    if (script.toLowerCase().contains("birthday")) {
      return "Celebrating a special birthday filled with love and joy 🎉";
    }

    if (script.toLowerCase().contains("travel")) {
      return "Capturing unforgettable travel memories ✈️";
    }

    if (script.toLowerCase().contains("family")) {
      return "Moments shared with the people who matter most ❤️";
    }

    return "A cinematic story captured through unforgettable moments.";
  }

  /// Split script into captions for each scene
  List<String> generateCaptions(String script, int imageCount) {
    List<String> captions = [];
    List<String> words = script.split(" ");

    int wordsPerCaption = (words.length / imageCount).ceil();

    for (int i = 0; i < imageCount; i++) {
      int start = i * wordsPerCaption;
      int end = start + wordsPerCaption;

      if (start >= words.length) {
        captions.add("");
        continue;
      }

      if (end > words.length) {
        end = words.length;
      }

      captions.add(words.sublist(start, end).join(" "));
    }

    return captions;
  }

  /// Motion planner based on music style
  List<String> generateMotions(String musicType) {
    if (musicType == "Happy") {
      return ["Zoom In", "Pan Right", "Zoom Out", "Pan Left", "Slow Push"];
    }

    if (musicType == "Emotional") {
      return ["Slow Push", "Zoom In", "Slow Push", "Zoom Out"];
    }

    if (musicType == "Vlog") {
      return ["Pan Left", "Pan Right", "Zoom In", "Zoom Out"];
    }

    return ["Zoom In", "Zoom Out", "Pan Left", "Pan Right", "Slow Push"];
  }

  /// Scene durations (FIXED → now List<int>)
  List<int> generateDurations(String musicType) {
    if (musicType == "Happy") {
      return [2, 2, 2, 2, 2];
    }

    if (musicType == "Emotional") {
      return [4, 4, 3, 4];
    }

    if (musicType == "Vlog") {
      return [3, 3, 3];
    }

    return [3, 3, 3, 3];
  }

  @override
  Widget build(BuildContext context) {
    final caption = generateCaption(script);
    final motions = generateMotions(music);
    final durations = generateDurations(music);
    final captions = generateCaptions(script, images.length);

    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Director"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "AI Storyboard",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// Main Caption
            Text(
              caption,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            Text(
              "Music Style: $music",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// Scene List
            Expanded(
              child: ListView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  final motion = motions[index % motions.length];
                  final duration = durations[index % durations.length];

                  return Card(
                    child: ListTile(
                      leading: Image.file(
                        images[index],
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text("Scene ${index + 1}"),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Motion: $motion • ${duration}s"),
                          const SizedBox(height: 4),
                          Text(
                            captions[index],
                            style: const TextStyle(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// NEXT BUTTON → Caption Style Screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CaptionStyleScreen(
                        images: images,
                        captions: captions,
                        durations: durations,
                        music: music,
                      ),
                    ),
                  );
                },
                child: const Text("Next: Caption Style"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
