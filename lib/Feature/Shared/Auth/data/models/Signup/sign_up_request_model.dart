class SignUpRequest {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;
  final String companyName;
  final double locationLatitude;
  final double locationLongitude;

  SignUpRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.companyName,
    required this.locationLatitude,
    required this.locationLongitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "password": password,
      "confirmPassword": confirmPassword,
      "companyName": companyName,
      "locationLatitude": locationLatitude,
      "locationLongitude": locationLongitude,
    };
  }
}
