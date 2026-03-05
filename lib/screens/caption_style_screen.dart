import 'dart:io';
import 'package:flutter/material.dart';
import 'preview_reel_screen.dart';

class CaptionStyleScreen extends StatefulWidget {
  final List<File> images;
  final List<String> captions;
  final List<int> durations;
  final String music;

  const CaptionStyleScreen({
    super.key,
    required this.images,
    required this.captions,
    required this.durations,
    required this.music,
  });

  @override
  State<CaptionStyleScreen> createState() => _CaptionStyleScreenState();
}

class _CaptionStyleScreenState extends State<CaptionStyleScreen> {
  String selectedStyle = "Fade";

  final List<String> styles = [
    "Fade",
    "Slide Up",
    "Slide Down",
    "Slide Left",
    "Slide Right",
    "Scale",
    "Typewriter",
    "Bounce",
    "Rotate",
    "Cinematic Fade"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caption Animation"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Choose Caption Animation",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: styles.length,
              itemBuilder: (context, index) {
                final style = styles[index];
                final isSelected = style == selectedStyle;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedStyle = style;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isSelected ? Colors.blue : Colors.grey.shade200,
                    ),
                    child: Center(
                      child: Text(
                        style,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Continue to Preview"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PreviewReelScreen(
                        images: widget.images,
                        captions: widget.captions,
                        music: widget.music,
                        captionAnimation: selectedStyle,
                      ),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
