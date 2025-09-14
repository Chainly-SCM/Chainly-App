class VideoUploadResponse {
  final String sessionId;
  final String status;
  final String message;

  VideoUploadResponse({
    required this.sessionId,
    required this.status,
    required this.message,
  });

  factory VideoUploadResponse.fromJson(Map<String, dynamic> json) {
    return VideoUploadResponse(
      sessionId: json['session_id'] ?? '',
      status: json['status'] ?? '',
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'session_id': sessionId, 'status': status, 'message': message};
  }
}
