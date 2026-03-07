import '../controllers/caption_controller.dart';
import '../widgets/caption_layer.dart';
import 'export_reel_screen.dart';
import '../data/caption_templates.dart';
import '../widgets/caption_editor_panel.dart';
import '../services/firebase_render_service.dart';

import 'package:share_plus/share_plus.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:provider/provider.dart';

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
  late CaptionController captionController;

  final AudioPlayer audioPlayer = AudioPlayer();

  int currentIndex = 0;
  int selectedTemplateIndex = 0;

  double volume = 1.0;

  late List<String> captions;

  String? renderedVideoUrl;

  TextStyle get selectedStyle => captionTemplates[selectedTemplateIndex].style;

  String get selectedAnimation =>
      captionTemplates[selectedTemplateIndex].animation;

  @override
  void initState() {
    super.initState();

    captions =
        widget.captions ?? List.generate(widget.images.length, (i) => "");

    /// Animation controller (continuous animation)
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    /// Caption controller
    captionController = CaptionController();
    captionController.initializeCaptions(
      captions,
      selectedStyle,
      selectedAnimation,
    );

    startMusic();

    Future.delayed(const Duration(seconds: 3), nextImage);
  }

  /// MUSIC
  Future<void> startMusic() async {
    await audioPlayer.stop();

    String musicFile = "music/cinematic.mp3";

    switch ((widget.music ?? "").toLowerCase()) {
      case "happy":
        musicFile = "music/happy.mp3";
        break;
      case "emotional":
        musicFile = "music/emotional.mp3";
        break;
      case "vlog":
        musicFile = "music/vlog.mp3";
        break;
      case "rain":
        musicFile = "music/rain.mp3";
        break;
      case "palagi":
        musicFile = "music/palagi.mp3";
        break;
    }

    await audioPlayer.setReleaseMode(ReleaseMode.loop);
    await audioPlayer.setVolume(volume);

    await audioPlayer.play(
      AssetSource(musicFile),
    );
  }

  /// IMAGE SLIDESHOW
  void nextImage() {
    if (!mounted) return;

    if (currentIndex < widget.images.length - 1) {
      setState(() => currentIndex++);

      Future.delayed(const Duration(seconds: 3), nextImage);
    } else {
      fadeOutMusic();
    }
  }

  /// MUSIC FADE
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

  /// FIREBASE RENDER
  Future<String> generateVideo() async {
    if (renderedVideoUrl != null) return renderedVideoUrl!;

    final imageUrls = await FirebaseRenderService.uploadImages(widget.images);

    final videoUrl = await FirebaseRenderService.renderReel(imageUrls);

    renderedVideoUrl = videoUrl;

    return renderedVideoUrl!;
  }

  Future<void> downloadReel() async {
    final videoUrl = await generateVideo();

    await Share.share(
      videoUrl,
      subject: "Created with ReelCraft",
    );
  }

  Future<void> shareReel() async {
    final videoUrl = await generateVideo();

    await Share.share(
      videoUrl,
      subject: "Created with ReelCraft 🎬",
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
    return ChangeNotifierProvider.value(
      value: captionController,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Preview Reel"),
        ),
        body: Stack(
          children: [
            /// IMAGE PREVIEW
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

            /// CAPTION LAYER
            CaptionLayer(
              controller: controller,
            ),

            /// NEXT BUTTON
            Positioned(
              bottom: 280,
              right: 20,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExportReelScreen(
                        images: widget.images,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Next",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            /// CAPTION EDITOR PANEL
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CaptionEditorPanel(
                onTemplateSelected: (index) {
                  setState(() {
                    selectedTemplateIndex = index;
                  });

                  captionController.updateStyle(
                    captionTemplates[index].style,
                  );

                  captionController.updateAnimation(
                    captionTemplates[index].animation,
                  );

                  /// restart animation
                  controller.reset();
                  controller.repeat(reverse: true);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
