import 'dart:io';
import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/feature/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'video_analysis_cubit.dart';

// Cubit
class VideoAnalysisCubit extends Cubit<VideoAnalysisState> {
  final VideoAnalysisRepository _repository;
  String? _currentSessionId;

  VideoAnalysisCubit(this._repository, {required int productionLineId})
    : super(VideoAnalysisInitial());

  String? get currentSessionId => _currentSessionId;

  /// Start the complete video analysis workflow
  Future<void> analyzeVideo(File videoFile) async {
    try {
      emit(VideoAnalysisUploading());

      // Step 1: Upload video
      final uploadResponse = await _repository.uploadVideo(videoFile);
      _currentSessionId = uploadResponse.sessionId;

      if (uploadResponse.sessionId.isEmpty) {
        emit(VideoAnalysisError('Upload failed: No session ID received'));
        return;
      }

      // Step 2: Poll for processing status
      await _pollProcessingStatus(uploadResponse.sessionId);
    } catch (e) {
      emit(VideoAnalysisError('Failed to start analysis: ${e.toString()}'));
    }
  }

  /// Poll processing status until completion
  Future<void> _pollProcessingStatus(String sessionId) async {
    try {
      while (true) {
        final status = await _repository.getProcessingStatus(sessionId);
        if (status.hasError) {
          emit(
            VideoAnalysisError(
              'Processing failed: ${status.currentStage}',
              sessionId: sessionId,
            ),
          );
          return;
        }
        if (status.isCompleted) {
          // Step 3: Download processed video
          await _downloadProcessedVideo(sessionId, status);
          return;
        }
        // Emit processing status
        emit(VideoAnalysisProcessing(status));
        // Wait before polling again
        await Future.delayed(const Duration(seconds: 3));
      }
    } catch (e) {
      emit(
        VideoAnalysisError(
          'Error during processing: ${e.toString()}',
          sessionId: sessionId,
        ),
      );
    }
  }

  /// Download the processed video
  Future<void> _downloadProcessedVideo(
    String sessionId,
    VideoProcessingStatus finalStatus,
  ) async {
    try {
      emit(
        VideoAnalysisProcessing(
          finalStatus.copyWith(currentStage: 'Downloading processed video...'),
        ),
      );

      final localVideoPath = await _repository.downloadProcessedVideo(
        sessionId,
      );

      emit(
        VideoAnalysisCompleted(
          localVideoPath: localVideoPath,
          finalStatus: finalStatus,
          sessionId: sessionId,
        ),
      );
    } catch (e) {
      emit(
        VideoAnalysisError(
          'Failed to download processed video: ${e.toString()}',
          sessionId: sessionId,
        ),
      );
    }
  }

  /// Retry the analysis with the same session (if available)
  Future<void> retryAnalysis() async {
    if (_currentSessionId != null) {
      emit(
        VideoAnalysisProcessing(
          VideoProcessingStatus(
            status: 'retrying',
            progress: 0,
            currentStage: 'Retrying analysis...',
            totalDefectDetections: 0,
            totalQrFound: 0,
            uniqueQrSaved: 0,
            outputVideoPath: '',
            videoPath: '',
            videoUrl: '',
            resultsUrl: '',
          ),
        ),
      );

      await _pollProcessingStatus(_currentSessionId!);
    } else {
      emit(VideoAnalysisError('No session to retry'));
    }
  }

  /// Reset to initial state
  void reset() {
    _currentSessionId = null;
    emit(VideoAnalysisInitial());
  }

  /// Check status manually (useful for debugging)
  Future<void> checkStatus() async {
    if (_currentSessionId != null) {
      try {
        final status = await _repository.getProcessingStatus(
          _currentSessionId!,
        );
        emit(VideoAnalysisProcessing(status));
      } catch (e) {
        emit(
          VideoAnalysisError(
            'Failed to check status: ${e.toString()}',
            sessionId: _currentSessionId,
          ),
        );
      }
    } else {
      emit(VideoAnalysisError('No active session'));
    }
  }
}

// Extension for VideoProcessingStatus to add copyWith method
extension VideoProcessingStatusExtension on VideoProcessingStatus {
  VideoProcessingStatus copyWith({
    String? status,
    double? progress,
    String? currentStage,
    int? totalDefectDetections,
    int? totalQrFound,
    int? uniqueQrSaved,
    String? outputVideoPath,
    String? videoPath,
    String? videoUrl,
    String? resultsUrl,
  }) {
    return VideoProcessingStatus(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      currentStage: currentStage ?? this.currentStage,
      totalDefectDetections:
          totalDefectDetections ?? this.totalDefectDetections,
      totalQrFound: totalQrFound ?? this.totalQrFound,
      uniqueQrSaved: uniqueQrSaved ?? this.uniqueQrSaved,
      outputVideoPath: outputVideoPath ?? this.outputVideoPath,
      videoPath: videoPath ?? this.videoPath,
      videoUrl: videoUrl ?? this.videoUrl,
      resultsUrl: resultsUrl ?? this.resultsUrl,
    );
  }
}
