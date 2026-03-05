import 'dart:io';
import 'package:flutter/material.dart';
import 'ai_director_screen.dart';

class ScriptMusicScreen extends StatefulWidget {
  final List<File> images;

  const ScriptMusicScreen({
    super.key,
    required this.images,
  });

  @override
  State<ScriptMusicScreen> createState() => _ScriptMusicScreenState();
}

class _ScriptMusicScreenState extends State<ScriptMusicScreen> {
  final TextEditingController scriptController = TextEditingController();

  String selectedMusic = "Cinematic";

  final List<String> musicTypes = [
    "Cinematic",
    "Happy",
    "Emotional",
    "Vlog",
    "Upbeat"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Script & Music"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SCRIPT TITLE

            const Text(
              "Reel Script",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// SCRIPT INPUT

            TextField(
              controller: scriptController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: "Describe your reel story...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            /// MUSIC TITLE

            const Text(
              "Music Style",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// MUSIC DROPDOWN

            DropdownButtonFormField<String>(
              value: selectedMusic,
              items: musicTypes.map((music) {
                return DropdownMenuItem<String>(
                  value: music,
                  child: Text(music),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedMusic = value!;
                });
              },
            ),

            const Spacer(),

            /// GENERATE AI REEL BUTTON

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AIDirectorScreen(
                        images: widget.images,
                        script: scriptController.text,
                        music: selectedMusic,
                      ),
                    ),
                  );
                },
                child: const Text("Generate AI Reel"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
