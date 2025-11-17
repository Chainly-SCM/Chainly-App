class VideoUploadResponse {
  final String sessionId;
  final String status;
  final String message;

  VideoUploadResponse({
    required this.sessionId,
    required this.status,
    required this.message,
  });

  static VideoUploadResponse fromJson(data) {
    print('🔍 VideoUploadResponse.fromJson called with data: $data');

    // Try different possible key names for session ID
    final sessionId =
        data['sessionId'] ??
        data['session_id'] ??
        data['SessionId'] ??
        data['sessionID'] ??
        '';

    final status =
        data['status'] ??
        data['Status'] ??
        data['queued'] ??
        ''; // Based on your logs showing "queued"

    final message = data['message'] ?? data['Message'] ?? data['msg'] ?? '';

    print('🎯 Extracted sessionId: "$sessionId"');
    print('🎯 Extracted status: "$status"');
    print('🎯 Extracted message: "$message"');

    if (sessionId.isEmpty) {
      print(
        '⚠️  WARNING: Session ID is empty! Available keys: ${data.keys.toList()}',
      );
    }

    return VideoUploadResponse(
      sessionId: sessionId,
      status: status,
      message: message,
    );
  }
}
