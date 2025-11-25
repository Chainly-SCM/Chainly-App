class SignUpRequest {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;

  // Manager fields
  final String? companyName;
  final double? locationLatitude;
  final double? locationLongitude;

  // Customer fields
  final String? phone;

  SignUpRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    this.companyName,
    this.locationLatitude,
    this.locationLongitude,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    // force the map type to accept nullable values
    final Map<String, dynamic> data = {
      "fullName": fullName,
      "email": email,
      "password": password,
      "confirmPassword": confirmPassword,
    };

    if (companyName != null) data["companyName"] = companyName;
    if (locationLatitude != null) data["locationLatitude"] = locationLatitude;
    if (locationLongitude != null) data["locationLongitude"] = locationLongitude;

    if (phone != null) data["phone"] = phone;

    return data;
  }
}
