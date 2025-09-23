import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';

abstract class VideoAnalysisState {}

class VideoAnalysisInitial extends VideoAnalysisState {}

class VideoAnalysisUploading extends VideoAnalysisState {
  final double progress;

  VideoAnalysisUploading({this.progress = 0.0});
}

class VideoAnalysisProcessing extends VideoAnalysisState {
  final VideoProcessingStatus status;

  VideoAnalysisProcessing(this.status);
}

class VideoAnalysisCompleted extends VideoAnalysisState {
  final String localVideoPath;
  final VideoProcessingStatus finalStatus;
  final String sessionId;
  final int? reportId;

  VideoAnalysisCompleted({
    required this.localVideoPath,
    required this.finalStatus,
    required this.sessionId,
    this.reportId,
  });
}

class VideoAnalysisError extends VideoAnalysisState {
  final String message;

  VideoAnalysisError(this.message);
}
