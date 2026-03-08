import '../models/reel_project.dart';

class HomeController {
  /// List of recent projects
  final List<ReelProject> recentProjects = [
    ReelProject(
      title: "Anime Reel",
      videoPath: "assets/videos/anime.mp4",
    ),
    ReelProject(
      title: "Car Reel",
      videoPath: "assets/videos/car.mp4",
    ),
    ReelProject(
      title: "Dance Reel",
      videoPath: "assets/videos/dance.mp4",
    ),
    ReelProject(
      title: "Train Reel",
      videoPath: "assets/videos/train.mp4",
    ),
  ];

  /// Future: load projects from storage
  List<ReelProject> getRecentProjects() {
    return recentProjects;
  }
}
