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

  VideoAnalysisCompleted({
    required this.localVideoPath,
    required this.finalStatus,
    required this.sessionId,
  });
}

class VideoAnalysisError extends VideoAnalysisState {
  final String message;
  final String ? sessionId;

  VideoAnalysisError(this.message, {this.sessionId});
}
