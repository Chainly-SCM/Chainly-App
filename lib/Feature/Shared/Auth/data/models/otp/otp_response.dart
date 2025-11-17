class OtpResponse {
  final String? message; 
  final bool success;

  OtpResponse({this.message, required this.success});

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      message: json['message'] ?? 'OTP validated successfully',
      success: true,
    );
  }
}
