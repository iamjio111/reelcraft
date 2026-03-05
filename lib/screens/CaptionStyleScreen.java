import 'dart:io';
import 'package:flutter/material.dart';
import 'preview_reel_screen.dart';

class CaptionStyleScreen extends StatefulWidget {
  final List<File> images;
  final List<String> captions;
  final String music;

  const CaptionStyleScreen({
    super.key,
    required this.images,
    required this.captions,
    required this.music,
  });

  @override
  State<CaptionStyleScreen> createState() => _CaptionStyleScreenState();
}

class _CaptionStyleScreenState extends State<CaptionStyleScreen> {
  String selectedAnimation = "Fade";
  String selectedFont = "Bold";
  Color selectedColor = Colors.white;

  final List<String> animations = ["Fade", "Slide", "Pop"];
  final List<String> fonts = ["Bold", "Minimal", "Subtitle"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caption Style"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Caption Animation
            const Text(
              "Caption Animation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: selectedAnimation,
              items: animations.map((a) {
                return DropdownMenuItem(
                  value: a,
                  child: Text(a),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedAnimation = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            /// Font Style
            const Text(
              "Font Style",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: selectedFont,
              items: fonts.map((f) {
                return DropdownMenuItem(
                  value: f,
                  child: Text(f),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedFont = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            /// Caption Color
            const Text(
              "Caption Color",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                colorButton(Colors.white),
                colorButton(Colors.yellow),
                colorButton(Colors.red),
                colorButton(Colors.blue),
              ],
            ),

            const Spacer(),

            /// Preview Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PreviewReelScreen(
                        images: images,
                        captions: widget.captions,
                        music: widget.music,
                      ),
                    ),
                  );

                },
                child: const Text("Preview Reel"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget colorButton(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black),
        ),
      ),
    );
  }
}