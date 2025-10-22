import 'dart:convert';

EcomUserProfileModel ecomUserProfileModelFromJson(String str) => EcomUserProfileModel.fromJson(json.decode(str));

class EcomUserProfileModel {
  bool? success;
  String? message;
  EcomUser? user;

  EcomUserProfileModel({
    this.success,
    this.message,
    this.user,
  });

  factory EcomUserProfileModel.fromJson(Map<String, dynamic> json) => EcomUserProfileModel(
        success: json["success"],
        message: json["message"],
        user: EcomUser.fromJson(json["user"]),
      );
}

class EcomUser {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? profilePicture;
  String? role;
  DateTime? createdAt;

  EcomUser({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.role,
    this.profilePicture,
    this.createdAt,
  });

  factory EcomUser.fromJson(Map<String, dynamic> json) => EcomUser(
        id: json["_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        role: json["role"],
        profilePicture: json["image"],
        createdAt: DateTime.parse(json["createdAt"]),
      );
}
