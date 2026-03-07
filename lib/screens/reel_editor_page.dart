import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reorderables/reorderables.dart';
import 'script_music_screen.dart';

class ReelEditorPage extends StatefulWidget {
  const ReelEditorPage({super.key});

  @override
  State<ReelEditorPage> createState() => _ReelEditorPageState();
}

class _ReelEditorPageState extends State<ReelEditorPage> {
  final ImagePicker picker = ImagePicker();

  List<File> images = [];

  Future<void> pickImages() async {
    final picked = await picker.pickMultiImage();

    if (picked.isNotEmpty) {
      setState(() {
        images.addAll(picked.map((e) => File(e.path)));
      });
    }
  }

  void goNext() {
    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add images first")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ScriptMusicScreen(images: images),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reel Editor"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SCENES TITLE
            const Text(
              "Scenes",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            /// HORIZONTAL TIMELINE
            SizedBox(
              height: 110,
              child: ReorderableWrap(
                scrollDirection: Axis.horizontal,
                spacing: 12,
                runSpacing: 12,
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    final item = images.removeAt(oldIndex);
                    images.insert(newIndex, item);
                  });
                },
                children: [
                  /// ADD IMAGE BUTTON
                  GestureDetector(
                    key: const ValueKey("add_button"),
                    onTap: pickImages,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white.withOpacity(.05),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: const Icon(Icons.add, size: 30),
                    ),
                  ),

                  /// SCENE THUMBNAILS
                  ...images.map((img) {
                    return Container(
                      key: ValueKey(img.path),
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(
                          img,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// CONTINUE BUTTON
            GestureDetector(
              onTap: goNext,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7B61FF),
                      Color(0xFF4FC3F7),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
