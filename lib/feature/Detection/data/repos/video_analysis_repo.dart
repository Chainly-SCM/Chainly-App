import 'dart:convert';
import 'dart:io';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_download_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_upload_response.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path_provider/path_provider.dart';

class VideoAnalysisRepository {
  final ApiService _apiService;

  VideoAnalysisRepository(this._apiService);

  /// Upload video and start processing
  Future<VideoUploadResponse> uploadVideo(File videoFile) async {
    try {
      print('🔍 Starting video upload...');

      // Validate file exists
      if (!await videoFile.exists()) {
        throw Exception('Video file does not exist: ${videoFile.path}');
      }

      String fileName = videoFile.path.split('/').last;

      // Check file size (limit to 100MB for now)
      final fileSize = await videoFile.length();
      const maxSize = 100 * 1024 * 1024; // 100MB
      if (fileSize > maxSize) {
        throw Exception(
          'Video file too large: ${fileSize / (1024 * 1024)}MB. Maximum size is ${maxSize / (1024 * 1024)}MB',
        );
      }

      // Handle file extension and naming
      String fileExtension = fileName.toLowerCase().split('.').last;
      String uploadFileName = fileName;

      // Special handling for legacy camera temp files - rename them to .mp4 (for backward compatibility)
      if (fileExtension == 'temp') {
        print(
          '📱 Detected legacy camera temporary file, renaming to .mp4 for upload',
        );
        fileExtension = 'mp4';
        uploadFileName = fileName.replaceAll(
          RegExp(r'\.temp$', caseSensitive: false),
          '.mp4',
        );
      }

      // Validate video file extension
      const supportedFormats = ['mp4', 'mov', 'avi', 'mkv', '3gp'];
      if (!supportedFormats.contains(fileExtension)) {
        throw Exception(
          'Unsupported video format: $fileExtension. Supported formats: ${supportedFormats.join(', ')}',
        );
      }

      print('📹 Uploading video: ${videoFile.path}');
      print('📏 File size: ${fileSize / (1024 * 1024)}MB');

      // Determine content type based on file extension
      String contentType = 'video/mp4'; // default
      switch (fileExtension) {
        case 'mp4':
          contentType = 'video/mp4';
          break;
        case 'mov':
          contentType = 'video/quicktime';
          break;
        case 'avi':
          contentType = 'video/x-msvideo';
          break;
        case 'mkv':
          contentType = 'video/x-matroska';
          break;
        case '3gp':
          contentType = 'video/3gpp';
          break;
      }

      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          videoFile.path,
          filename: uploadFileName,
          contentType: MediaType.parse(contentType),
        ),
      });

      // Use the ApiService's postFormData method for multipart upload
      print('🚀 Making API call to video prediction service...');
      final response = await _apiService.postFormData(
        'https://chainly.azurewebsites.net/api/Predictions/get-video-predictions',
        data: formData,
      );

      print('📡 Upload Response Status: ${response.statusCode}');
      print('📡 Upload Response Data: ${response.data}');

      if (response.statusCode == 200) {
        if (response.data is Map<String, dynamic>) {
          final uploadResponse = VideoUploadResponse.fromJson(response.data);
          print(
            '✅ Upload successful! Session ID: "${uploadResponse.sessionId}"',
          );
          return uploadResponse;
        } else if (response.data is String) {
          try {
            final decoded = jsonDecode(response.data);
            if (decoded is Map<String, dynamic>) {
              final uploadResponse = VideoUploadResponse.fromJson(decoded);
              print(
                '✅ Upload successful! Session ID: "${uploadResponse.sessionId}"',
              );
              return uploadResponse;
            }
          } catch (_) {
            throw Exception('Unexpected response format: ${response.data}');
          }
        }
        throw Exception(
          'Unexpected response type: ${response.data.runtimeType}',
        );
      } else {
        throw Exception(
          'Failed to upload video: ${response.statusCode} - ${response.statusMessage}',
        );
      }
    } on DioException catch (e) {
      String errorMessage = 'Network error uploading video: ';
      if (e.response != null) {
        errorMessage += 'Status ${e.response!.statusCode}';
        if (e.response!.data != null) {
          errorMessage += ' - ${e.response!.data}';
        }
      } else {
        errorMessage += e.message ?? 'Unknown network error';
      }
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('Repository: Failed to upload video - $e');
    }
  }

  /// Get processing status for a session
  Future<VideoProcessingStatus> getProcessingStatus(String sessionId) async {
    try {
      print('🚀 Getting processing status for sessionId: "$sessionId"');

      final response = await _apiService.get(
        'https://chainly.azurewebsites.net/api/Predictions/processing-status/$sessionId',
        options: Options(headers: {'Accept': '*/*'}),
      );

      print('📡 Processing Status Response Status: ${response.statusCode}');
      print('📡 Processing Status Response Data: ${response.data}');

      if (response.statusCode == 200) {
        dynamic data = response.data;
        if (data is String) {
          print('🔄 Converting string response to JSON');
          data = jsonDecode(data);
        }
        print('📊 Final processed data: $data');
        return VideoProcessingStatus.fromJson(data);
      } else {
        throw Exception(
          'Failed to get status: ${response.statusCode} - ${response.statusMessage}',
        );
      }
    } on DioException catch (e) {
      String errorMessage = 'Network error getting status: ';
      if (e.response != null) {
        errorMessage += 'Status ${e.response!.statusCode}';
        if (e.response!.data != null) {
          errorMessage += ' - ${e.response!.data}';
        }
      } else {
        errorMessage += e.message ?? 'Unknown network error';
      }
      throw Exception(errorMessage);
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
      print('⬇️ Downloading video for sessionId: "$sessionId"');
      print('⬇️ Save path: "$savePath"');

      final response = await _apiService.get(
        'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId',
        options: Options(
          responseType: ResponseType.bytes,
          headers: {'Accept': '*/*'},
        ),
      );

      print('📥 Download Response Status: ${response.statusCode}');
      print(
        '📥 Download Response Data Size: ${response.data?.length ?? 0} bytes',
      );

      if (response.statusCode == 200) {
        // Save the video file to local storage
        final file = File(savePath);
        await file.writeAsBytes(response.data);
        return savePath;
      } else {
        throw Exception('Failed to download video: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Repository: Failed to download video - $e');
    }
  }

  /// Get video download information
  Future<VideoDownloadResponse> getVideoDownloadInfo(String sessionId) async {
    try {
      print('ℹ️ Getting video download info for sessionId: "$sessionId"');

      final response = await _apiService.get(
        'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId',
        options: Options(headers: {'Accept': 'application/json'}),
      );

      print('📋 Download Info Response Status: ${response.statusCode}');
      print('📋 Download Info Response Data: ${response.data}');
      print(
        '📋 Download Info Response Data Type: ${response.data.runtimeType}',
      );

      if (response.statusCode == 200) {
        // Check if response.data is already a Map or needs to be parsed
        Map<String, dynamic> jsonData;
        if (response.data is String) {
          // If the API returns a string instead of JSON, create a default response
          print(
            '⚠️ API returned String instead of JSON, creating default response',
          );
          final downloadUrl =
              'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId';
          jsonData = {
            'video_path': '',
            'video_url': downloadUrl,
            'download_url': downloadUrl,
            'file_size_bytes': 0,
          };
        } else if (response.data is Map<String, dynamic>) {
          jsonData = response.data;
        } else {
          // Fallback for unexpected data types
          print(
            '⚠️ Unexpected response data type: ${response.data.runtimeType}',
          );
          final downloadUrl =
              'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId';
          jsonData = {
            'video_path': '',
            'video_url': downloadUrl,
            'download_url': downloadUrl,
            'file_size_bytes': 0,
          };
        }

        return VideoDownloadResponse.fromJson(jsonData);
      } else {
        throw Exception(
          'Failed to get download info: ${response.statusMessage}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Network error getting download info: ${e.message}');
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
