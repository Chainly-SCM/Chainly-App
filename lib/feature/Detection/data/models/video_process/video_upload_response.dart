class VideoUploadResponse {
  final String sessionId;
  final String status;
  final String message;

  VideoUploadResponse({
    required this.sessionId,
    required this.status,
    required this.message,
  });

  static Future<VideoUploadResponse> fromJson(data) async {
    return VideoUploadResponse(
      sessionId: data['sessionId'] ?? '',
      status: data['status'] ?? '',
      message: data['message'] ?? '',
    );
  }




}
