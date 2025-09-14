class LoginResponse {
  final String token;
  final String? userId;
  final String? email;

  LoginResponse({
    required this.token,
    this.userId,
    this.email,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json["token"] ?? "",
      userId: json["userId"],
      email: json["email"],
    );
  }
}
