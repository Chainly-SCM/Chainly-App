class LoginRequest {
  final String email;
  final String password;
  final bool rememberMe;
  final bool isCustomer;

  LoginRequest({
    required this.email,
    required this.password,
    required this.isCustomer,
    this.rememberMe = false,
  });

  Map<String, dynamic> toJson() {
    return {"email": email,
     "password": password,
      "rememberMe": rememberMe,
      "isCustomer": isCustomer};
  }
}
