import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gallery_saver/gallery_saver.dart';
import 'package:video_compress/video_compress.dart';
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class PreviewReelScreen extends StatefulWidget {
  final List<File> images;
  final List<String>? captions;
  final String? music;
  final String captionAnimation;

  const PreviewReelScreen({
    super.key,
    required this.images,
    this.captions,
    this.music,
    required this.captionAnimation,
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

    captions =
        widget.captions ?? List.generate(widget.images.length, (i) => "");

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    startMusic();
    Future.delayed(const Duration(seconds: 3), nextImage);
  }

  /// MUSIC ENGINE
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
      default:
        musicFile = "music/cinematic.mp3";
    }

    await audioPlayer.setVolume(volume);
    await audioPlayer.play(AssetSource(musicFile));
  }

  void nextImage() {
    if (!mounted) return;

    if (currentIndex < widget.images.length - 1) {
      setState(() {
        currentIndex++;
      });

      Future.delayed(const Duration(seconds: 3), nextImage);
    } else {
      fadeOutMusic();
    }
  }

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

  /// 🎬 GENERATE VIDEO FILE
  Future<File> generateVideo() async {
    final directory = await getTemporaryDirectory();

    final filePath =
        "${directory.path}/reel_${DateTime.now().millisecondsSinceEpoch}.mp4";

    final videoFile = File(filePath);

    // Temporary simulation (replace later with real renderer)
    await widget.images.first.copy(videoFile.path);

    return videoFile;
  }

  /// 📥 SAVE TO PHONE
  Future<void> downloadReel() async {
    final video = await generateVideo();

    await GallerySaver.saveVideo(video.path);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Video saved to gallery 🎬")),
    );
  }

  /// 📤 SHARE TO SOCIAL MEDIA
  Future<void> shareReel() async {
    final video = await generateVideo();

    await Share.shareXFiles(
      [XFile(video.path)],
      text: "Check out my cinematic reel created with ReelCraft 🎬",
    );
  }

  /// CAPTION STYLE
  Widget captionText(String text) {
    return Text(
      text,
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
    );
  }

  Widget buildCaptionAnimation(String text) {
    return FadeTransition(
      opacity: controller,
      child: captionText(text),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No images available")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Preview Reel"),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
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

          Positioned(
            bottom: 120,
            left: 20,
            right: 20,
            child: buildCaptionAnimation(captions[currentIndex]),
          ),

          /// EXPORT BUTTONS
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.download, color: Colors.white),
                    onPressed: downloadReel,
                  ),
                  IconButton(
                    icon: const Icon(Icons.facebook, color: Colors.white),
                    onPressed: shareReel,
                  ),
                  IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.white),
                    onPressed: shareReel,
                  ),
                  IconButton(
                    icon: const Icon(Icons.music_note, color: Colors.white),
                    onPressed: shareReel,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
