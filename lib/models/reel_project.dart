class ReelProject {
  /// Project title
  final String title;

  /// Path to preview video
  final String videoPath;

  /// Optional: images used in reel
  final List<String>? images;

  /// Optional: background music
  final String? music;

  /// Optional: caption text
  final String? caption;

  ReelProject({
    required this.title,
    required this.videoPath,
    this.images,
    this.music,
    this.caption,
  });
}
