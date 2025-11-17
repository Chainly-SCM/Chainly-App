import 'dart:convert';

class ProfileModel {
  final String profilePicture;
  final String name;
  final String email;
  final String companyName;

  ProfileModel({
    required this.profilePicture,
    required this.name,
    required this.email,
    required this.companyName,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      profilePicture: json['profilePicture']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      companyName: json['companyName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profilePicture': profilePicture,
      'name': name,
      'email': email,
      'companyName': companyName,
    };
  }

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));
}
