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

class _SceneScriptScreenState extends State<SceneScriptScreen> {
  int currentScene = 0;
  final TextEditingController captionController = TextEditingController();

  void nextScene() {
    if (currentScene < widget.images.length - 1) {
      setState(() {
        currentScene++;
        captionController.clear();
      });
    }
  }

  void previousScene() {
    if (currentScene > 0) {
      setState(() {
        currentScene--;
        captionController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// IMAGE PREVIEW
            SizedBox(
              height: 280,
              width: double.infinity,
              child: Image.file(
                widget.images[currentScene],
                fit: BoxFit.cover,
              ),
            ),

            /// CONTENT AREA
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    /// SCENE INDICATOR
                    Text(
                      "Scene ${currentScene + 1} / ${widget.images.length}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// CAPTION BOX
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF14141B),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        controller: captionController,
                        maxLines: 4,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "Write caption for this scene...",
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(20),
                        ),
                      ),
                    ),

                    const Spacer(),

                    /// NAVIGATION BUTTONS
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
                            child: const Text(
                              "Next",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
