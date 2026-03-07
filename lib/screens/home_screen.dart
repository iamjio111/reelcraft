import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late VideoPlayerController backgroundController;

  @override
  void initState() {
    super.initState();

    backgroundController =
        VideoPlayerController.asset('assets/videos/background.mp4')
          ..setLooping(true)
          ..setVolume(0)
          ..initialize().then((_) {
            backgroundController.play();
            if (mounted) setState(() {});
          });
  }

  @override
  void dispose() {
    backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND VIDEO
          Positioned.fill(
            child: backgroundController.value.isInitialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: backgroundController.value.size.width,
                      height: backgroundController.value.size.height,
                      child: VideoPlayer(backgroundController),
                    ),
                  )
                : Container(color: Colors.black),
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

                /// CREATE REEL BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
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
                            Icon(Icons.movie_creation_outlined,
                                color: Colors.white),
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

                /// SCROLLABLE RECENT PROJECTS
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: const [
                      _ProjectCard(
                        video: "assets/videos/anime.mp4",
                        title: "Anime Reel",
                      ),
                      SizedBox(width: 14),
                      _ProjectCard(
                        video: "assets/videos/car.mp4",
                        title: "Car Reel",
                      ),
                      SizedBox(width: 14),
                      _ProjectCard(
                        video: "assets/videos/train.mp4",
                        title: "Train Reel",
                      ),
                      SizedBox(width: 14),
                      _ProjectCard(
                        video: "assets/videos/dance.mp4",
                        title: "Dance Reel",
                      ),
                    ],
                  ),
                ),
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
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String video;
  final String title;

  const _ProjectCard({
    required this.video,
    required this.title,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  late VideoPlayerController controller;
  bool playing = false;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.video)
      ..setLooping(true)
      ..initialize().then((_) {
        if (mounted) setState(() {});
      });
  }

  void togglePlay() {
    if (playing) {
      controller.pause();
    } else {
      controller.play();
    }

    setState(() {
      playing = !playing;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: togglePlay,
      child: Container(
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white54),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              controller.value.isInitialized
                  ? FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    )
                  : Container(color: Colors.black),
              if (!playing)
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 35,
                    color: Colors.white,
                  ),
                ),
              Positioned(
                bottom: 6,
                left: 8,
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
