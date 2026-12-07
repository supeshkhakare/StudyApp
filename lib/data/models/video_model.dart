class VideoModel {
  final int id;
  final int subjectId;
  final String videoId;
  final String title;
  final String youtubeUrl;
  final String thumbnail;
  final String duration;
  final DateTime createdAt;

  VideoModel({
    required this.id,
    required this.subjectId,
    required this.videoId,
    required this.title,
    required this.youtubeUrl,
    required this.thumbnail,
    required this.duration,
    required this.createdAt,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      subjectId: json['subject_id'],
      videoId: json['video_id'] ?? '',
      title: json['title'] ?? '',
      youtubeUrl: json['youtube_url'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      duration: json['duration'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_id': subjectId,
      'video_id': videoId,
      'title': title,
      'youtube_url': youtubeUrl,
      'thumbnail': thumbnail,
      'duration': duration,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
