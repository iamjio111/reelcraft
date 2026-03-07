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
  final TextEditingController titleController = TextEditingController();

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
    double screenWidth = MediaQuery.of(context).size.width;

    /// 3 IMAGES PER ROW
    double itemSize = (screenWidth - 80) / 3;

    return Scaffold(
      appBar: AppBar(title: const Text("Reel Editor")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// GRADIENT HERO HEADER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7B61FF),
                    Color(0xFF4FC3F7),
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Create Cinematic Reel",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Add images and arrange scenes",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// REEL TITLE
            const Text(
              "Reel Title",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter reel title (optional)",
                filled: true,
                fillColor: Colors.white.withOpacity(.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// SCENES
            const Text(
              "Scenes",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            /// ADD IMAGE BUTTON
            GestureDetector(
              onTap: pickImages,
              child: Container(
                width: itemSize,
                height: itemSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white.withOpacity(.05),
                ),
                child: const Icon(Icons.add, size: 30),
              ),
            ),

            const SizedBox(height: 20),

            /// DRAGGABLE SCENE GRID (3 PER ROW)
            ReorderableWrap(
              spacing: 10,
              runSpacing: 10,
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  final item = images.removeAt(oldIndex);
                  images.insert(newIndex, item);
                });
              },
              children: images.map((img) {
                return Container(
                  key: ValueKey(img.path),
                  width: itemSize,
                  height: itemSize,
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
