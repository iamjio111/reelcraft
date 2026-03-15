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
          /// VIDEO BACKGROUND
          const Positioned.fill(
            child: VideoBackground(
              videoPath: "assets/videos/background.mp4",
            ),
          ),

          /// CINEMATIC GRADIENT OVERLAY
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black26,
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
                const SizedBox(height: 35),

                /// APP TITLE (25% smaller)
                const Text(
                  "ReelCraft",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 1.2,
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

                const SizedBox(height: 30),

                /// CREATE NEW REEL BUTTON (50% smaller)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: openCreateReel,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(.25),
                                Colors.white.withOpacity(.08),
                              ],
                            ),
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
                                size: 22,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Create New Reel",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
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

                const SizedBox(height: 35),

                /// TOOL BUTTONS
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _HomeTool(Icons.play_circle_fill, "Templates"),
                    _HomeTool(Icons.folder, "Drafts"),
                    _HomeTool(Icons.auto_awesome, "AI Tools"),
                  ],
                ),

                const SizedBox(height: 35),

                /// RECENT PROJECTS TITLE
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Recent Projects",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// RECENT PROJECT STRIP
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
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.white.withOpacity(.15),
                border: Border.all(
                  color: Colors.white.withOpacity(.35),
                ),
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
