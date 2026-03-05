import 'dart:io';
import 'package:flutter/material.dart';
import 'preview_reel_screen.dart';

class CaptionStyleScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caption Style"),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text("Continue to Preview"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PreviewReelScreen(
                  images: images,
                  captions: captions,
                  music: music,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
