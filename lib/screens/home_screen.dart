import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0F1A),
      appBar: AppBar(
        title: const Text("ReelCraft"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// CREATE NEW REEL BUTTON
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/setup');
              },
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF4A6CF7),
                      Color(0xFF6A8DFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Center(
                  child: Text(
                    "🎬 Create New Reel",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// QUICK TOOLS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                ToolButton(
                  icon: Icons.video_library,
                  label: "Templates",
                ),
                ToolButton(
                  icon: Icons.folder,
                  label: "Drafts",
                ),
                ToolButton(
                  icon: Icons.auto_awesome,
                  label: "AI Tools",
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Recent Projects",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  ProjectCard("Travel Reel"),
                  ProjectCard("Food Vlog"),
                  ProjectCard("Fitness Edit"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ToolButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const ToolButton({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1C2A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 28,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white70),
        ),
      ],
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;

  const ProjectCard(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1C2A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
