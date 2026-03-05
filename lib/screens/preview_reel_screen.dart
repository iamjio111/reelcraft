import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class PreviewReelScreen extends StatefulWidget {
  final List<File> images;
  final List<String>? captions;
  final String? music;

  const PreviewReelScreen({
    super.key,
    required this.images,
    this.captions,
    this.music,
  });

  @override
  State<PreviewReelScreen> createState() => _PreviewReelScreenState();
}

class _PreviewReelScreenState extends State<PreviewReelScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  final AudioPlayer audioPlayer = AudioPlayer();

  int currentIndex = 0;

  double volume = 1.0;

  late List<String> captions;

  @override
  void initState() {
    super.initState();

    /// SAFE CAPTION GENERATION
    captions =
        widget.captions ?? List.generate(widget.images.length, (index) => "");

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    startMusic();

    Future.delayed(const Duration(seconds: 3), nextImage);
  }

  /// START MUSIC BASED ON SELECTED STYLE
  Future<void> startMusic() async {
    String musicFile;

    switch ((widget.music ?? "cinematic").toLowerCase()) {
      case "happy":
        musicFile = "music/happy.mp3";
        break;

      case "emotional":
        musicFile = "music/emotional.mp3";
        break;

      case "vlog":
        musicFile = "music/vlog.mp3";
        break;

      case "upbeat":
        musicFile = "music/upbeat.mp3";
        break;

      case "cinematic":
      default:
        musicFile = "music/cinematic.mp3";
        break;
    }

    await audioPlayer.setVolume(volume);

    await audioPlayer.play(
      AssetSource(musicFile),
    );
  }

  void nextImage() {
    if (currentIndex < widget.images.length - 1) {
      setState(() {
        currentIndex++;
      });

      Future.delayed(const Duration(seconds: 3), nextImage);
    } else {
      fadeOutMusic();
    }
  }

  /// FADE OUT MUSIC AT THE END OF REEL
  Future<void> fadeOutMusic() async {
    Timer.periodic(const Duration(milliseconds: 200), (timer) async {
      volume -= 0.05;

      if (volume <= 0) {
        volume = 0;
        await audioPlayer.stop();
        timer.cancel();
      }

      await audioPlayer.setVolume(volume);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// SAFETY CHECK
    if (widget.images.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text("No images available"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Preview Reel"),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          /// IMAGE ANIMATION
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              double scale = 1 + (controller.value * 0.2);

              return Transform.scale(
                scale: scale,
                child: Image.file(
                  widget.images[currentIndex],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              );
            },
          ),

          /// CAPTION OVERLAY
          Positioned(
            bottom: 80,
            left: 20,
            right: 20,
            child: Text(
              captions[currentIndex],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Colors.black,
                    offset: Offset(2, 2),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
