import 'dart:convert';

class ProfileModel {
  final String profilePicture;
  final String name;
  final String email;
  // backend may return either `companyName` (manager) or `phone` (customer)
  final String? companyName;
  final String? phone;

  ProfileModel({
    required this.profilePicture,
    required this.name,
    required this.email,
    this.companyName,
    this.phone,
  });

  /// A unified contact field for the UI: prefer `phone` if present, otherwise `companyName`.
  String get contact {
    final p = phone ?? '';
    final c = companyName ?? '';
    if (p.isNotEmpty) return p;
    if (c.isNotEmpty) return c;
    return '';
  }

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      profilePicture: json['profilePicture']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      companyName: json['companyName']?.toString(),
      phone: json['phone']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profilePicture': profilePicture,
      'name': name,
      'email': email,
      if (companyName != null) 'companyName': companyName,
      if (phone != null) 'phone': phone,
    };
  }

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));
}
