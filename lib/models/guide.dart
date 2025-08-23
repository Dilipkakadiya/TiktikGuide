class Guide {
  final String id;
  final String title;
  final String categoryId;
  final String difficulty; // Beginner / Advanced
  final List<String> steps;
  final String? videoUrl; // TikTok or YouTube
  bool saved;

  Guide({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.difficulty,
    required this.steps,
    this.videoUrl,
    this.saved = false,
  });
}