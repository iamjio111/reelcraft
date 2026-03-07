import 'dart:io';
import 'package:flutter/material.dart';
import 'preview_reel_screen.dart';

class SceneScriptScreen extends StatefulWidget {
  final List<File> images;
  final String? music;
  final String captionAnimation;

  const SceneScriptScreen({
    super.key,
    required this.images,
    this.music,
    required this.captionAnimation,
  });

  @override
  State<SceneScriptScreen> createState() => _SceneScriptScreenState();
}

class _SceneScriptScreenState extends State<SceneScriptScreen> {
  int currentIndex = 0;
  late List<TextEditingController> captionControllers;

  @override
  void initState() {
    super.initState();

    captionControllers = List.generate(
      widget.images.length,
      (_) => TextEditingController(),
    );
  }

  void nextScene() {
    if (currentIndex < widget.images.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void previousScene() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  void goToPreview() {
    final captions =
        captionControllers.map((controller) => controller.text).toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewReelScreen(
          images: widget.images,
          captions: captions,
          music: widget.music,
          captionAnimation: widget.captionAnimation,
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in captionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = widget.images[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Write Scene Captions"),
      ),
      body: Column(
        children: [
          /// IMAGE PREVIEW
          Expanded(
            flex: 5,
            child: Image.file(
              image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),

          /// SCENE COUNTER
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "Scene ${currentIndex + 1} / ${widget.images.length}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          /// CAPTION INPUT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: captionControllers[currentIndex],
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Write caption for this scene...",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// NAVIGATION BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              /// PREVIOUS
              ElevatedButton(
                onPressed: previousScene,
                child: const Text("Previous"),
              ),

              /// NEXT OR PREVIEW
              currentIndex == widget.images.length - 1
                  ? ElevatedButton(
                      onPressed: goToPreview,
                      child: const Text("Preview Reel"),
                    )
                  : ElevatedButton(
                      onPressed: nextScene,
                      child: const Text("Next"),
                    ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
