import 'dart:convert';
import 'dart:io';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_download_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_upload_response.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

class VideoAnalysisApiService {
  final ApiService _apiService;

  VideoAnalysisApiService(this._apiService);

  /// Upload video to get processing started
  Future<VideoUploadResponse> uploadVideo(File videoFile) async {
    try {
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

      // Validate video file extension and determine content type
      final fileExtension = fileName.toLowerCase().split('.').last;
      const supportedFormats = ['mp4', 'mov', 'avi', 'mkv', '3gp', 'temp'];
      
      // Special handling for camera temp files
      if (fileExtension == 'temp') {
        print('📱 Detected camera temporary file, treating as mp4');
      } else if (!supportedFormats.contains(fileExtension)) {
        throw Exception(
          'Unsupported video format: $fileExtension. Supported formats: ${supportedFormats.where((f) => f != 'temp').join(', ')}',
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
          filename: fileName,
          contentType: MediaType.parse(contentType),
        ),
      });

      // Use the main API service which includes authentication and proper headers
      final response = await _apiService.dio.post(
        'https://chainly.azurewebsites.net/api/Predictions/get-video-predictions',
        data: formData,
        options: Options(
          headers: {'Content-Type': 'multipart/form-data', 'Accept': '*/*'},
        ),
      );

      if (response.statusCode == 200) {
        if (response.data is Map<String, dynamic>) {
          print(
            '📋 Response Keys: ${(response.data as Map<String, dynamic>).keys.toList()}',
          );
          final uploadResponse = VideoUploadResponse.fromJson(response.data);
          print('✅ Final Session ID: "${uploadResponse.sessionId}"');
          print('✅ Session ID isEmpty: ${uploadResponse.sessionId.isEmpty}');
          return uploadResponse;
        } else if (response.data is String) {
          try {
            final decoded = jsonDecode(response.data);
            print('Decoded JSON Data: $decoded');
            print('Decoded JSON Data Type: ${decoded.runtimeType}');
            if (decoded is Map<String, dynamic>) {
              final uploadResponse = VideoUploadResponse.fromJson(decoded);
              print(
                '✅ Final Session ID (from string): "${uploadResponse.sessionId}"',
              );
              print(
                '✅ Session ID isEmpty (from string): ${uploadResponse.sessionId.isEmpty}',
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
      // Provide more detailed error information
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
      throw Exception('Unexpected error uploading video: $e');
    }
  }

  /// Check processing status using session ID
  Future<VideoProcessingStatus> getProcessingStatus(String sessionId) async {
    try {
      print('🚀 getProcessingStatus called with sessionId: "$sessionId"');
      print('🚀 sessionId isEmpty: ${sessionId.isEmpty}');
      print(
        '🚀 Making request to: /api/Predictions/processing-status/$sessionId',
      );

      final response = await _apiService.dio.get(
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
      throw Exception('Unexpected error getting status: $e');
    }
  }

  /// Download processed video
  Future<String> downloadVideo(String sessionId, String savePath) async {
    try {
      print('⬇️ downloadVideo called with sessionId: "$sessionId"');
      print('⬇️ savePath: "$savePath"');
      print('⬇️ Making request to: /api/Predictions/download-video/$sessionId');

      final response = await _apiService.dio.get(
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
    } on DioException catch (e) {
      throw Exception('Network error downloading video: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error downloading video: $e');
    }
  }

  /// Get video download information (without actually downloading)
  Future<VideoDownloadResponse> getVideoDownloadInfo(String sessionId) async {
    try {
      print('ℹ️ getVideoDownloadInfo called with sessionId: "$sessionId"');
      print('ℹ️ Making request to: /api/Predictions/download-video/$sessionId');

      final response = await _apiService.dio.get(
        'https://chainly.azurewebsites.net/api/Predictions/download-video/$sessionId',
        options: Options(headers: {'Accept': 'application/json'}),
      );

      print('📋 Download Info Response Status: ${response.statusCode}');
      print('📋 Download Info Response Data: ${response.data}');

      if (response.statusCode == 200) {
        return VideoDownloadResponse.fromJson(response.data);
      } else {
        throw Exception(
          'Failed to get download info: ${response.statusMessage}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Network error getting download info: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error getting download info: $e');
    }
  }
}
