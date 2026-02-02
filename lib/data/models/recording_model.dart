class RecordingModel {
  final String id;
  final String title;
  final String batch;
  final DateTime date;
  final String duration;
  final String thumbnailUrl;
  final String videoUrl;
  final String? youtubeUrl;

  RecordingModel({
    required this.id,
    required this.title,
    required this.batch,
    required this.date,
    required this.duration,
    required this.thumbnailUrl,
    required this.videoUrl,
    this.youtubeUrl,
  });
}
