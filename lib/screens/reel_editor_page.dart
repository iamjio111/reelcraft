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

  String selectedMusic = "";
  String playingMusic = "";

  bool navigating = false; // prevents multiple screen pushes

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

  /// PLAY / PAUSE MUSIC
  void previewMusic(String name) async {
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
    });
  }

  /// SELECT MUSIC
  void selectMusic(String name) {
    setState(() {
      selectedMusic = name;
    });
  }

  /// NAVIGATE TO CAPTION SCREEN
  void goNext() {
    if (navigating) return;

    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add images first")),
      );
      return;
    }

    if (selectedMusic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select music")),
      );
      return;
    }

    navigating = true;

    Navigator.pushReplacement(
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
      backgroundColor: const Color(0xFF0B0B0F),
      appBar: AppBar(
        title: const Text("Reel Editor"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// SCENES TITLE
              const Text(
                "Scenes",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              /// SCENE STRIP
              SizedBox(
                height: 90,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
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
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFF14141B),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),

                      /// IMAGE THUMBNAILS
                      ...images.map((img) {
                        return Container(
                          key: ValueKey(img.path),
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.file(img, fit: BoxFit.cover),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// MUSIC TITLE
              const Text(
                "Music",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              /// MUSIC LIST
              Expanded(
                child: ListView(
                  children: musicLibrary.keys.map((music) {
                    bool selected = music == selectedMusic;
                    bool playing = music == playingMusic;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF14141B),
                        borderRadius: BorderRadius.circular(12),
                        border: selected
                            ? Border.all(
                                color: const Color(0xFFB6FF00),
                                width: 2,
                              )
                            : null,
                      ),
                      child: SizedBox(
                        height: 36,
                        child: Row(
                          children: [
                            IconButton(
                              padding: EdgeInsets.zero,
                              iconSize: 18,
                              icon: Icon(
                                playing ? Icons.pause : Icons.play_arrow,
                                color: Colors.white,
                              ),
                              onPressed: () => previewMusic(music),
                            ),
                            Expanded(
                              child: Text(
                                music,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            selected
                                ? const Icon(
                                    Icons.check,
                                    color: Color(0xFFB6FF00),
                                    size: 18,
                                  )
                                : IconButton(
                                    padding: EdgeInsets.zero,
                                    iconSize: 18,
                                    icon: const Icon(
                                      Icons.radio_button_unchecked,
                                      color: Colors.white54,
                                    ),
                                    onPressed: () => selectMusic(music),
                                  ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 12),

              /// CONTINUE BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: goNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB6FF00),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
