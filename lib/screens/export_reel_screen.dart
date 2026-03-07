import '../services/firebase_render_service.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';

class ExportReelScreen extends StatefulWidget {
  final List<File> images;

  const ExportReelScreen({
    super.key,
    required this.images,
  });

  @override
  State<ExportReelScreen> createState() => _ExportReelScreenState();
}

class _ExportReelScreenState extends State<ExportReelScreen> {
  bool rendering = false;
  String? videoUrl;

  Future<void> exportVideo() async {
    setState(() {
      rendering = true;
    });

    final imageUrls = await FirebaseRenderService.uploadImages(widget.images);

    final url = await FirebaseRenderService.renderReel(imageUrls);

    setState(() {
      videoUrl = url;
      rendering = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Export Reel"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: exportVideo,
              child: const Text("Render Video"),
            ),
            const SizedBox(height: 30),
            if (rendering) const CircularProgressIndicator(),
            const SizedBox(height: 30),
            if (videoUrl != null) ...[
              ElevatedButton.icon(
                icon: const Icon(Icons.download),
                label: const Text("Download"),
                onPressed: () {
                  Share.share(videoUrl!);
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                icon: const Icon(Icons.share),
                label: const Text("Share to Social Media"),
                onPressed: () {
                  Share.share(videoUrl!);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
