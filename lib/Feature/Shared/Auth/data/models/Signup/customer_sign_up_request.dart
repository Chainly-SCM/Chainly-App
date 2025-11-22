class CustomerSignUpRequest {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;

  CustomerSignUpRequest({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'FullName': fullName,
      'Email': email,
      'Phone': phone,
      'Password': password,
      'ConfirmPassword': confirmPassword,
    };
  }
}
