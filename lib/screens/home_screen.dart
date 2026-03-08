import '../widgets/recent_projects_strip.dart';
import '../widgets/video_background.dart';
import 'dart:ui';
import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import '../models/reel_project.dart';
import 'project_setup_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = HomeController();

  void openCreateReel() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProjectSetupPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<ReelProject> projects = homeController.getRecentProjects();

    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND VIDEO
          const Positioned.fill(
            child: VideoBackground(
              videoPath: "assets/videos/background.mp4",
            ),
          ),

          /// DARK GRADIENT
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black54,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30),

                /// TITLE
                const Text(
                  "ReelCraft",
                  style: TextStyle(
                    fontSize: 33,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "by Jio",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 25),

                /// CREATE NEW REEL BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: openCreateReel,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(35),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35),
                            color: Colors.white.withOpacity(.10),
                            border: Border.all(
                              color: Colors.white.withOpacity(.35),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.movie_creation_outlined,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Create New Reel",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// TOOL BUTTONS
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _HomeTool(Icons.play_circle_fill, "Templates"),
                    _HomeTool(Icons.folder, "Drafts"),
                    _HomeTool(Icons.auto_awesome, "AI Tools"),
                  ],
                ),

                const SizedBox(height: 30),

                /// RECENT PROJECTS TITLE
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Recent Projects",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// RECENT PROJECTS STRIP
                RecentProjectsStrip(projects: projects),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeTool extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HomeTool(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withOpacity(.15),
            border: Border.all(color: Colors.white30),
          ),
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
