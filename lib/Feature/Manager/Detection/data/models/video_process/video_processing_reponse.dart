class VideoProcessingStatus {
  final String status;
  final double progress;
  final String currentStage;
  final int totalDefectDetections;
  final int totalQrFound;
  final int uniqueQrSaved;
  final String outputVideoPath;
  final String videoPath;
  final String videoUrl;
  final String resultsUrl;

  VideoProcessingStatus({
    required this.status,
    required this.progress,
    required this.currentStage,
    required this.totalDefectDetections,
    required this.totalQrFound,
    required this.uniqueQrSaved,
    required this.outputVideoPath,
    required this.videoPath,
    required this.videoUrl,
    required this.resultsUrl,
  });

  factory VideoProcessingStatus.fromJson(Map<String, dynamic> json) {
    return VideoProcessingStatus(
      status: json['status'] ?? '',
      progress: (json['progress'] ?? 0).toDouble(),
      currentStage: json['current_stage'] ?? '',
      totalDefectDetections: json['total_defect_detections'] ?? 0,
      totalQrFound: json['total_qr_found'] ?? 0,
      uniqueQrSaved: json['unique_qr_saved'] ?? 0,
      outputVideoPath: json['output_video_path'] ?? '',
      videoPath: json['video_path'] ?? '',
      videoUrl: json['video_url'] ?? '',
      resultsUrl: json['results_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'progress': progress,
      'current_stage': currentStage,
      'total_defect_detections': totalDefectDetections,
      'total_qr_found': totalQrFound,
      'unique_qr_saved': uniqueQrSaved,
      'output_video_path': outputVideoPath,
      'video_path': videoPath,
      'video_url': videoUrl,
      'results_url': resultsUrl,
    };
  }

  bool get isCompleted => status.toLowerCase() == 'completed';
  bool get isProcessing =>
      status.toLowerCase() == 'processing' || status.toLowerCase() == 'queued';
  bool get hasError =>
      status.toLowerCase() == 'error' || status.toLowerCase() == 'failed';
}
