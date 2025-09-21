import 'dart:convert';
import 'dart:io';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_download_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_processing_reponse.dart';
import 'package:chainly/feature/Detection/data/models/video_process/video_upload_response.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class VideoAnalysisApiService {
  late final Dio _dio;
  static const String baseUrl = 'https://chainly.azurewebsites.net';

  VideoAnalysisApiService(ApiService apiService) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(minutes: 30),
        receiveTimeout: const Duration(minutes: 30),
        sendTimeout: const Duration(minutes: 30),
      ),
    );

    // Add interceptors for debugging
    _dio.interceptors.add(
       PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: false,
        maxWidth: 90,
      ),
    );
    
    
  }

  /// Upload video to get processing started
  Future<VideoUploadResponse> uploadVideo(File videoFile) async {
    try {
      String fileName = videoFile.path.split('/').last;
      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          videoFile.path,
          filename: fileName,
        ),
      });

      final response = await _dio.post(
        '/api/Predictions/get-video-predictions',
        data: formData,
        options: Options(
          headers: {'Content-Type': 'multipart/form-data', 'Accept': '*/*'},
        ),
      );
      if (response.statusCode == 200) {
        if (response.data is Map<String, dynamic>) {
          return VideoUploadResponse.fromJson(response.data);
        } else if (response.data is String) {
          // Try to decode if it's a JSON string
          try {
            final decoded = jsonDecode(response.data);
            if (decoded is Map<String, dynamic>) {
              return VideoUploadResponse.fromJson(decoded);
            }
          } catch (_) {
            throw Exception('Unexpected response format: ${response.data}');
          }
        }
        throw Exception(
          'Unexpected response type: ${response.data.runtimeType}',
        );
      } else {
        throw Exception('Failed to upload video: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      throw Exception('Network error uploading video: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error uploading video: $e');
    }
  }

  /// Check processing status using session ID
  Future<VideoProcessingStatus> getProcessingStatus(String sessionId) async {
    try {
      final response = await _dio.get(
        '/api/Predictions/processing-status/$sessionId',
        options: Options(headers: {'Accept': '*/*'}),
      );

      if (response.statusCode == 200) {
        dynamic data = response.data;
        if (data is String) {
          data = jsonDecode(data);
        }
        return VideoProcessingStatus.fromJson(data);
      } else {
        throw Exception('Failed to get status: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      throw Exception('Network error getting status: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error getting status: $e');
    }
  }

  /// Download processed video
  Future<String> downloadVideo(String sessionId, String savePath) async {
    try {
      final response = await _dio.get(
        '/api/Predictions/download-video/$sessionId',
        options: Options(
          responseType: ResponseType.bytes,
          headers: {'Accept': '*/*'},
        ),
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
      final response = await _dio.get(
        '/api/Predictions/download-video/$sessionId',
        options: Options(headers: {'Accept': 'application/json'}),
      );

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
