import 'dart:convert';

EcomProductReviewModel ecomProductReviewModelFromJson(String str) =>
    EcomProductReviewModel.fromJson(json.decode(str));

class EcomProductReviewModel {
  bool? success;
  String? message;
  List<Review>? reviews;
  int? total;
  double? rating;
  int? totalPages;

  EcomProductReviewModel({
    this.success,
    this.message,
    this.reviews,
    this.total,
    this.rating,
    this.totalPages,
  });

  factory EcomProductReviewModel.fromJson(Map<String, dynamic> json) =>
      EcomProductReviewModel(
        success: json["success"],
        message: json["message"],
        reviews:
            List<Review>.from(json["reviews"].map((x) => Review.fromJson(x))),
        total: json["total"],
        rating: json["rating"],
        totalPages: json["totalPages"],
      );
}

class Review {
  String? id;
  UserId? userId;
  String? reviewText;
  double? rating;
  DateTime? createdAt;

  Review({
    this.id,
    this.userId,
    this.reviewText,
    this.rating,
    this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        id: json["_id"],
        userId: UserId.fromJson(json["userId"]),
        reviewText: json["reviewText"],
        rating: json["rating"],
        createdAt: DateTime.parse(json["createdAt"]),
      );
}

class UserId {
  String? id;
  String? name;
  String? profileImage;

  UserId({
    this.id,
    this.name,
    this.profileImage,
  });

  factory UserId.fromJson(Map<String, dynamic> json) => UserId(
        id: json["_id"],
        name: json["name"],
        profileImage: json["profileImage"],
      );
}
