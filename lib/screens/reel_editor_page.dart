import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reorderables/reorderables.dart';
import 'package:audioplayers/audioplayers.dart';
import 'scene_script_screen.dart';

class ReelEditorPage extends StatefulWidget {
  const ReelEditorPage({super.key});

  @override
  State<ReelEditorPage> createState() => _ReelEditorPageState();
}

class _ReelEditorPageState extends State<ReelEditorPage> {
  final ImagePicker picker = ImagePicker();
  final AudioPlayer audioPlayer = AudioPlayer();

  List<File> images = [];

  String selectedMusic = "Cinematic";
  String playingMusic = "";

  /// MUSIC LIBRARY
  final Map<String, String> musicLibrary = {
    "Cinematic": "assets/music/cinematic.mp3",
    "Happy": "assets/music/happy.mp3",
    "Emotional": "assets/music/emotional.mp3",
    "Vlog": "assets/music/vlog.mp3",
    "Rain": "assets/music/rain.mp3",
    "Palagi": "assets/music/palagi.mp3",
  };

  Future<void> pickImages() async {
    final picked = await picker.pickMultiImage();

    if (picked.isNotEmpty) {
      setState(() {
        images.addAll(picked.map((e) => File(e.path)));
      });
    }
  }

  /// PLAY OR PAUSE MUSIC
  void toggleMusic(String name) async {
    String path = musicLibrary[name]!;

    if (playingMusic == name) {
      await audioPlayer.stop();
      setState(() {
        playingMusic = "";
      });
      return;
    }

    await audioPlayer.stop();
    await audioPlayer.play(AssetSource(path.replaceFirst("assets/", "")));

    setState(() {
      playingMusic = name;
      selectedMusic = name;
    });
  }

  void goNext() {
    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add images first")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SceneScriptScreen(
          images: images,
          music: musicLibrary[selectedMusic]!,
          captionAnimation: "fade",
        ),
      ),
    );
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reel Editor")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SCENES
            const Text(
              "Scenes",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 16),

            /// SCENE TIMELINE
            SizedBox(
              height: 110,
              child: ReorderableWrap(
                scrollDirection: Axis.horizontal,
                spacing: 12,
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    final item = images.removeAt(oldIndex);
                    images.insert(newIndex, item);
                  });
                },
                children: [
                  /// ADD IMAGE BUTTON
                  GestureDetector(
                    key: const ValueKey("add"),
                    onTap: pickImages,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white.withOpacity(.05),
                      ),
                      child: const Icon(Icons.add, size: 30),
                    ),
                  ),

                  /// SCENE IMAGES
                  ...images.map((img) {
                    return Container(
                      key: ValueKey(img.path),
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(img, fit: BoxFit.cover),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// MUSIC TITLE
            const Text(
              "Music Style",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 16),

            /// SCROLLABLE MUSIC LIST
            Expanded(
              child: ListView(
                children: musicLibrary.keys.map((music) {
                  bool selected = selectedMusic == music;
                  bool playing = playingMusic == music;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedMusic = music;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: selected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF7B61FF),
                                  Color(0xFF4FC3F7),
                                ],
                              )
                            : null,
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            music,
                            style: TextStyle(
                              fontSize: 16,
                              color: selected ? Colors.white : Colors.white70,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              playing ? Icons.pause_circle : Icons.play_circle,
                              size: 28,
                            ),
                            onPressed: () => toggleMusic(music),
                          )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 10),

            /// CONTINUE BUTTON
            GestureDetector(
              onTap: goNext,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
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
                      color: Colors.white,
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
