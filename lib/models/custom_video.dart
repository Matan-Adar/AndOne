class CustomVideo {
  final String title;
  final dynamic videoUrl;
  final String? description;
  final String? subtitle;

  CustomVideo({
    required this.title,
    required this.videoUrl,
    this.description,
    this.subtitle,
  });
}
