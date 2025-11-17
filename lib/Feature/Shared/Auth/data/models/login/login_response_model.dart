class LoginResponse {
  final String token;
  final String? userId;
  final String? email;
  final DateTime? refreshTokenExpiration;

  LoginResponse({
    required this.token,
    this.userId,
    this.email,
    this.refreshTokenExpiration,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json["token"] ?? "",
      userId: json["userId"],
      email: json["email"],
      refreshTokenExpiration: json['refreshTokenExpiration'] != null
          ? DateTime.tryParse(json['refreshTokenExpiration'].toString())
          : null,
    );
  }
}
