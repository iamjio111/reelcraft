import 'package:flutter/material.dart';

import '../models/reel_project.dart';
import 'project_preview_card.dart';

class RecentProjectsStrip extends StatelessWidget {
  final List<ReelProject> projects;

  const RecentProjectsStrip({
    super.key,
    required this.projects,
  });

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return const SizedBox(
        height: 120,
        child: Center(
          child: Text(
            "No recent projects",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];

          return ProjectPreviewCard(
            videoPath: project.videoPath,
            title: project.title,
          );
        },
      ),
    );
  }
}
