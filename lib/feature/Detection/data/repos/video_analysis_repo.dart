import 'dart:io';
import 'package:chainly/feature/Detection/data/models/video_process/video_download_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_upload_response.dart';
import 'package:chainly/feature/Detection/data/services/video_analysis_service.dart';
import 'package:path_provider/path_provider.dart';

class VideoAnalysisRepository {
  final VideoAnalysisApiService _apiService;

  VideoAnalysisRepository(this._apiService);

  /// Upload video and start processing
  Future<VideoUploadResponse> uploadVideo(File videoFile) async {
    try {
      return await _apiService.uploadVideo(videoFile);
    } catch (e) {
      throw Exception('Repository: Failed to upload video - $e');
    }
  }

  /// Get processing status for a session
  Future<VideoProcessingStatus> getProcessingStatus(String sessionId) async {
    try {
      return await _apiService.getProcessingStatus(sessionId);
    } catch (e) {
      throw Exception('Repository: Failed to get processing status - $e');
    }
  }

  /// Download processed video to local storage
  Future<String> downloadProcessedVideo(String sessionId) async {
    try {
      // Get app documents directory for saving the video
      final directory = await getApplicationDocumentsDirectory();
      final videoDir = Directory('${directory.path}/processed_videos');

      // Create directory if it doesn't exist
      if (!await videoDir.exists()) {
        await videoDir.create(recursive: true);
      }

      // Generate unique filename
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final savePath =
          '${videoDir.path}/processed_video_${sessionId}_$timestamp.mp4';

      // Download and save the video
      return await _apiService.downloadVideo(sessionId, savePath);
    } catch (e) {
      throw Exception('Repository: Failed to download video - $e');
    }
  }

  /// Get video download information
  Future<VideoDownloadResponse> getVideoDownloadInfo(String sessionId) async {
    try {
      return await _apiService.getVideoDownloadInfo(sessionId);
    } catch (e) {
      throw Exception('Repository: Failed to get download info - $e');
    }
  }

  /// Poll for processing status until completion
  Stream<VideoProcessingStatus> pollProcessingStatus(String sessionId) async* {
    while (true) {
      try {
        final status = await getProcessingStatus(sessionId);
        yield status;

        // Break if processing is complete or failed
        if (status.isCompleted || status.hasError) {
          break;
        }

        // Wait 3 seconds before next poll
        await Future.delayed(const Duration(seconds: 3));
      } catch (e) {
        yield VideoProcessingStatus(
          status: 'error',
          progress: 0,
          currentStage: 'Error occurred',
          totalDefectDetections: 0,
          totalQrFound: 0,
          uniqueQrSaved: 0,
          outputVideoPath: '',
          videoPath: '',
          videoUrl: '',
          resultsUrl: '',
        );
        break;
      }
    }
  }
}
