import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../controllers/render_controller.dart';

class ExportReelScreen extends StatefulWidget {
  const ExportReelScreen({super.key});

  @override
  State<ExportReelScreen> createState() => _ExportReelScreenState();
}

class _ExportReelScreenState extends State<ExportReelScreen> {
  int index = 0;

  List<File> images = [];
  List<String> captions = [];
  String? music;

  bool initialized = false;
  bool rendering = false;

  final AudioPlayer player = AudioPlayer();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (initialized) return;

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    images = List<File>.from(args["images"]);
    captions = List<String>.from(args["captions"]);
    music = args["music"];

    print("ExportReelScreen loaded");
    print("Music selected: $music");

    initialized = true;

    startPreview();
    playMusic();
  }

  void startPreview() async {
    while (mounted && images.isNotEmpty) {
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      setState(() {
        index = (index + 1) % images.length;
      });
    }
  }

  void playMusic() async {
    if (music == null || music!.isEmpty) {
      print("No music selected");
      return;
    }

    try {
      await player.setReleaseMode(ReleaseMode.loop);

      String assetPath = music!.replaceFirst("assets/", "");

      print("Playing asset: $assetPath");

      await player.play(
        AssetSource(assetPath),
      );
    } catch (e) {
      print("Music error: $e");
    }
  }

  /// 🔥 RENDER REEL
  Future<void> renderReel() async {
    if (music == null) return;

    setState(() {
      rendering = true;
    });

    final renderer = RenderController();

    final videoPath = await renderer.renderReel(
      images: images,
      music: music!,
    );

    setState(() {
      rendering = false;
    });

    if (videoPath != null) {
      print("Reel rendered at: $videoPath");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Reel exported: $videoPath"),
        ),
      );
    }
  }

  @override
  void dispose() {
    player.stop();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.file(
              images[index],
              fit: BoxFit.cover,
            ),
          ),

          /// CAPTION
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Text(
                captions[index],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 10,
                      color: Colors.black,
                    )
                  ],
                ),
              ),
            ),
          ),

          /// BACK BUTTON
          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                player.stop();
                Navigator.pop(context);
              },
            ),
          ),

          /// 🔥 RENDER BUTTON
          Positioned(
            bottom: 40,
            right: 20,
            child: ElevatedButton.icon(
              onPressed: rendering ? null : renderReel,
              icon: const Icon(Icons.movie),
              label: Text(rendering ? "Rendering..." : "Render Reel"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB6FF00),
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
