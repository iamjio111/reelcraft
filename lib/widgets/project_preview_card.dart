import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ProjectPreviewCard extends StatefulWidget {
  final String videoPath;
  final String title;

  const ProjectPreviewCard({
    super.key,
    required this.videoPath,
    required this.title,
  });

  @override
  State<ProjectPreviewCard> createState() => _ProjectPreviewCardState();
}

class _ProjectPreviewCardState extends State<ProjectPreviewCard> {
  late VideoPlayerController controller;

  bool playing = false;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.videoPath)
      ..setLooping(true)
      ..setVolume(1)
      ..initialize().then((_) {
        if (mounted) setState(() {});
      });
  }

  void togglePlay() {
    if (!controller.value.isInitialized) return;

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
        width: 110,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white54),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              /// VIDEO PREVIEW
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

              /// PLAY ICON
              if (!playing)
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 36,
                    color: Colors.white,
                  ),
                ),

              /// TITLE
              Positioned(
                bottom: 8,
                left: 10,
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
