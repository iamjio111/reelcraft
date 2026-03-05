import 'script_music_screen.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';

class UploadImagesScreen extends StatefulWidget {
  const UploadImagesScreen({super.key});

  @override
  State<UploadImagesScreen> createState() => _UploadImagesScreenState();
}

class _UploadImagesScreenState extends State<UploadImagesScreen> {
  final ImagePicker _picker = ImagePicker();

  List<File> images = [];

  Future<void> pickImages() async {
    final List<XFile> selected = await _picker.pickMultiImage();

    if (selected.isNotEmpty) {
      setState(() {
        images.addAll(selected.map((e) => File(e.path)));
      });
    }
  }

  void removeImage(int index) {
    setState(() {
      images.removeAt(index);
    });
  }

  void goToScriptMusic() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ScriptMusicScreen(
          images: images,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Images"),
      ),
      body: Column(
        children: [
          /// Upload Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: pickImages,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library, size: 36),
                    SizedBox(height: 10),
                    Text("Upload Images"),
                    Text(
                      "Tap to select from gallery",
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),
              ),
            ),
          ),

          /// Image Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ReorderableGridView.builder(
                itemCount: images.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    final element = images.removeAt(oldIndex);
                    images.insert(newIndex, element);
                  });
                },
                itemBuilder: (context, index) {
                  return Stack(
                    key: ValueKey(images[index].path),
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          images[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 5,
                        right: 5,
                        child: GestureDetector(
                          onTap: () => removeImage(index),
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ),

          /// Bottom Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text("${images.length} images selected"),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: images.isEmpty ? null : goToScriptMusic,
                    child: const Text("Continue"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
