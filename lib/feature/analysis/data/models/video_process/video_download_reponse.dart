class VideoDownloadResponse {
  final String videoPath;
  final String videoUrl;
  final String downloadUrl;
  final int fileSizeBytes;

  VideoDownloadResponse({
    required this.videoPath,
    required this.videoUrl,
    required this.downloadUrl,
    required this.fileSizeBytes,
  });

  factory VideoDownloadResponse.fromJson(Map<String, dynamic> json) {
    return VideoDownloadResponse(
      videoPath: json['video_path'] ?? '',
      videoUrl: json['video_url'] ?? '',
      downloadUrl: json['download_url'] ?? '',
      fileSizeBytes: json['file_size_bytes'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'video_path': videoPath,
      'video_url': videoUrl,
      'download_url': downloadUrl,
      'file_size_bytes': fileSizeBytes,
    };
  }
}
