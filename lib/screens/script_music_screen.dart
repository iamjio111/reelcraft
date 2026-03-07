import 'scene_script_screen.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class ScriptMusicScreen extends StatefulWidget {
  final List<File> images;

  const ScriptMusicScreen({
    super.key,
    required this.images,
  });

  @override
  State<ScriptMusicScreen> createState() => _ScriptMusicScreenState();
}

class _ScriptMusicScreenState extends State<ScriptMusicScreen> {
  final AudioPlayer previewPlayer = AudioPlayer();

  String selectedMusic = "Cinematic";

  String? currentlyPlaying;
  bool isPaused = false;

  final List<String> musicTypes = [
    "Cinematic",
    "Happy",
    "Emotional",
    "Vlog",
    "Rain",
    "Palagi"
  ];

  /// GET MUSIC FILE
  String getMusicFile(String music) {
    switch (music.toLowerCase()) {
      case "cinematic":
        return "music/cinematic.mp3";
      case "happy":
        return "music/happy.mp3";
      case "emotional":
        return "music/emotional.mp3";
      case "vlog":
        return "music/vlog.mp3";
      case "rain":
        return "music/rain.mp3";
      case "palagi":
        return "music/palagi.mp3";
      default:
        return "music/cinematic.mp3";
    }
  }

  /// PLAY / PAUSE PREVIEW
  Future<void> togglePreview(String music) async {
    if (currentlyPlaying == music) {
      if (isPaused) {
        await previewPlayer.resume();
        setState(() {
          isPaused = false;
        });
      } else {
        await previewPlayer.pause();
        setState(() {
          isPaused = true;
        });
      }

      return;
    }

    await previewPlayer.stop();

    final file = getMusicFile(music);

    await previewPlayer.play(AssetSource(file));

    setState(() {
      currentlyPlaying = music;
      isPaused = false;
    });
  }

  void goNext() {
    previewPlayer.stop();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SceneScriptScreen(
          images: widget.images,
          music: selectedMusic,
          captionAnimation: "fade",
        ),
      ),
    );
  }

  @override
  void dispose() {
    previewPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Music Selection"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Background Music",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Preview music before selecting your reel soundtrack.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// MUSIC LIST
            Expanded(
              child: ListView.builder(
                itemCount: musicTypes.length,
                itemBuilder: (context, index) {
                  final music = musicTypes[index];

                  final isCurrent = currentlyPlaying == music;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: selectedMusic == music
                          ? Colors.blue.withOpacity(.2)
                          : Colors.white.withOpacity(.05),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      /// PLAY / PAUSE BUTTON
                      leading: IconButton(
                        icon: Icon(
                          isCurrent && !isPaused
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                        onPressed: () {
                          togglePreview(music);
                        },
                      ),

                      title: Text(
                        music,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      /// SELECT MUSIC
                      trailing: Radio<String>(
                        value: music,
                        groupValue: selectedMusic,
                        onChanged: (value) {
                          setState(() {
                            selectedMusic = value!;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// CONTINUE BUTTON
            GestureDetector(
              onTap: goNext,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7B61FF),
                      Color(0xFF4FC3F7),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
