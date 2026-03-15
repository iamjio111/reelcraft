import '../animations/caption_animation_engine.dart';
import '../data/caption_templates.dart';
import 'dart:io';
import 'package:flutter/material.dart';

class SceneScriptScreen extends StatefulWidget {
  final List<File> images;
  final String music;
  final String captionAnimation;

  const SceneScriptScreen({
    super.key,
    required this.images,
    required this.music,
    required this.captionAnimation,
  });

  @override
  State<SceneScriptScreen> createState() => _SceneScriptScreenState();
}

class _SceneScriptScreenState extends State<SceneScriptScreen>
    with SingleTickerProviderStateMixin {
  int currentScene = 0;

  final TextEditingController captionController = TextEditingController();

  List<String> captions = [];

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    /// initialize captions
    captions = List.generate(widget.images.length, (_) => "");

    captionController.text = captions[0];

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    captionController.dispose();
    super.dispose();
  }

  void restartAnimation() {
    _animationController.reset();
    _animationController.repeat();
  }

  void nextScene() {
    /// save caption
    captions[currentScene] = captionController.text;

    if (currentScene < widget.images.length - 1) {
      setState(() {
        currentScene++;
        captionController.text = captions[currentScene];
      });

      restartAnimation();
    } else {
      /// PREVIEW REEL
      Navigator.pushNamed(
        context,
        "/exportReel",
        arguments: {
          "images": widget.images,
          "captions": captions,
          "music": widget.music,
          "captionAnimation": selectedAnimation,
        },
      );
    }
  }

  void previousScene() {
    captions[currentScene] = captionController.text;

    if (currentScene > 0) {
      setState(() {
        currentScene--;
        captionController.text = captions[currentScene];
      });

      restartAnimation();
    }
  }

  Widget captionText() {
    return Text(
      captionController.text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 32,
        fontWeight: FontWeight.bold,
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

  Widget buildCaptionPreview() {
    if (captionController.text.isEmpty) {
      return const SizedBox();
    }

    double width = MediaQuery.of(context).size.width;

    return CaptionAnimationEngine.build(
      animation: selectedAnimation,
      controller: _animationController,
      screenWidth: width,
      child: captionText(),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isLastScene = currentScene == widget.images.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// IMAGE PREVIEW
              SizedBox(
                height: 260,
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: Image.file(
                        widget.images[currentScene],
                        fit: BoxFit.cover,
                      ),
                    ),
                    buildCaptionPreview(),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    /// SCENE COUNTER
                    Text(
                      "Scene ${currentScene + 1} / ${widget.images.length}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// CAPTION INPUT
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.12,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF14141B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: captionController,
                          style: const TextStyle(color: Colors.white),
                          onChanged: (_) {
                            setState(() {});
                            restartAnimation();
                          },
                          maxLines: null,
                          expands: true,
                          decoration: const InputDecoration(
                            hintText: "Write caption for this scene...",
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(20),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// ANIMATION PACK SELECTOR
                    buildAnimationPackSelector((packIndex) {
                      setState(() {});
                      restartAnimation();
                    }),

                    const SizedBox(height: 12),

                    /// ANIMATION SELECTOR
                    buildAnimationSelector((animation) {
                      setState(() {});
                      restartAnimation();
                    }),

                    const SizedBox(height: 40),

                    /// BUTTONS
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: previousScene,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1C1C22),
                              foregroundColor: Colors.white70,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text("Previous"),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: nextScene,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB6FF00),
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: Text(
                              isLastScene ? "Preview Reel" : "Next",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
