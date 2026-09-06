import 'dart:io';
import 'package:chainly/Feature/Manager/Detection/data/models/video_process/video_download_reponse.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

// Cubit
class VideoAnalysisCubit extends Cubit<VideoAnalysisState> {
  final VideoAnalysisRepository _repository;
  final ReportsRepository _reportsRepository;
  String? _currentSessionId;
  int? _reportId;
  final int? productionLineId;

  VideoAnalysisCubit(
    this._repository,
    this._reportsRepository, {
    this.productionLineId,
  }) : super(VideoAnalysisInitial());

  String? get currentSessionId => _currentSessionId;

  /// Start the complete video analysis workflow
  Future<void> analyzeVideo(File videoFile) async {
    try {
      print('🎬 Starting video analysis for file: ${videoFile.path}');
      emit(VideoAnalysisUploading());

      // Step 1: Upload video
      print('📤 Uploading video...');
      final uploadResponse = await _repository.uploadVideo(videoFile);
      _currentSessionId = uploadResponse.sessionId;

      print('✅ Upload completed!');
      print('🎯 Session ID from upload: "${uploadResponse.sessionId}"');
      print('🎯 Upload status: "${uploadResponse.status}"');
      print('🎯 Upload message: "${uploadResponse.message}"');
      print('🎯 Session ID isEmpty: ${uploadResponse.sessionId.isEmpty}');
      print('🎯 Stored currentSessionId: "$_currentSessionId"');

      if (uploadResponse.sessionId.isEmpty) {
        print('❌ Session ID is empty! Emitting error...');
        emit(
          VideoAnalysisError(
            'Upload failed: No session ID received. Status: ${uploadResponse.status}, Message: ${uploadResponse.message}',
          ),
        );
        return;
      }

      // Step 2: Poll for processing status
      print(
        '🔄 Starting status polling with sessionId: "${uploadResponse.sessionId}"',
      );
      await _pollProcessingStatus(uploadResponse.sessionId);
    } catch (e) {
      print('💥 Error in analyzeVideo: $e');
      emit(VideoAnalysisError(_formatErrorMessage(e)));
    }
  }

  /// Format error messages for user-friendly display
  String _formatErrorMessage(dynamic error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout) {
        return 'Connection timed out. Please check your internet connection and try again.';
      } else if (error.type == DioExceptionType.receiveTimeout) {
        return 'Server took too long to respond. Please try again.';
      } else if (error.type == DioExceptionType.sendTimeout) {
        return 'Failed to send data. Please check your connection and try again.';
      } else if (error.type == DioExceptionType.unknown) {
        if (error.error is SocketException) {
          return 'Network error: No internet connection. Please check your WiFi or mobile data.';
        }
        return 'Network error occurred. Please check your connection and try again.';
      }
      // Check for specific HTTP status codes
      if (error.response?.statusCode == 500) {
        return 'Server error occurred. The analysis service is temporarily unavailable. Please try again in a few moments.';
      } else if (error.response?.statusCode == 503) {
        return 'Service temporarily unavailable. Please try again later.';
      } else if (error.response?.statusCode == 400) {
        return 'Invalid video format or file. Please ensure your video is in a supported format (MP4, MOV, AVI, MKV, 3GP).';
      } else if (error.response?.statusCode == 413) {
        return 'Video file is too large. Please upload a smaller video (max 100MB).';
      } else if (error.response?.statusCode == 401 ||
          error.response?.statusCode == 403) {
        return 'Authentication failed. Please log in again.';
      }
    } else if (error is SocketException) {
      return 'Network connection failed. Please check your internet connection.';
    }
    return 'An unexpected error occurred. Please try again or contact support.';
  }

  /// Poll processing status until completion
  Future<void> _pollProcessingStatus(String sessionId) async {
    try {
      print('🔄 _pollProcessingStatus started with sessionId: "$sessionId"');
      int pollCount = 0;

      while (true) {
        pollCount++;
        print('🔍 Poll attempt #$pollCount for sessionId: "$sessionId"');

        final status = await _repository.getProcessingStatus(sessionId);
        print(
          '📊 Status received: ${status.status}, Stage: ${status.currentStage}, Progress: ${status.progress}%',
        );

        if (status.hasError) {
          print('❌ Processing failed with error: ${status.currentStage}');
          emit(VideoAnalysisError('Processing failed: ${status.currentStage}'));
          return;
        }
        if (status.isCompleted) {
          print('✅ Processing completed! Moving to download phase...');
          // Step 3: Download processed video
          await _downloadProcessedVideo(sessionId, status);
          return;
        }
        // Emit processing status
        print('⏳ Still processing... emitting status update');
        emit(VideoAnalysisProcessing(status));
        // Wait before polling again
        print('⏰ Waiting 3 seconds before next poll...');
        await Future.delayed(const Duration(seconds: 3));
      }
    } catch (e) {
      emit(VideoAnalysisError(_formatErrorMessage(e)));
    }
  }

  /// Download the processed video
  Future<void> _downloadProcessedVideo(
    String sessionId,
    VideoProcessingStatus finalStatus,
  ) async {
    try {
      print('📥 _downloadProcessedVideo started with sessionId: "$sessionId"');
      print(
        '📥 Final status: ${finalStatus.status}, VideoUrl: ${finalStatus.videoUrl}',
      );

      emit(
        VideoAnalysisProcessing(
          finalStatus.copyWith(currentStage: 'Downloading processed video...'),
        ),
      );

      print('⬇️ Starting video download...');
      final localVideoPath = await _repository.downloadProcessedVideo(
        sessionId,
      );
      print('✅ Video downloaded to: $localVideoPath');

      // Create download info from the successful download
      final downloadUrl =
          'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId';
      final downloadInfo = VideoDownloadResponse(
        videoPath: localVideoPath,
        videoUrl: downloadUrl,
        downloadUrl: downloadUrl,
        fileSizeBytes:
            0, // We could get the actual file size from the downloaded file if needed
      );
      print('✅ Download info created: ${downloadInfo.videoUrl}');

      print(
        '🎉 Analysis completed! Emitting final state with sessionId: "$sessionId"',
      );
      print('📊 Report ID: $_reportId (${_reportId.runtimeType})');

      emit(
        VideoAnalysisCompleted(
          localVideoPath: localVideoPath,
          finalStatus: finalStatus,
          sessionId: sessionId,
          reportId: _reportId,

          downloadInfo: downloadInfo, // Add download info to the final state
        ),
      );
    } catch (e) {
      print('💥 Error in _downloadProcessedVideo: $e');
      emit(VideoAnalysisError(_formatErrorMessage(e)));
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
        emit(VideoAnalysisError('Failed to check status: ${e.toString()}'));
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
