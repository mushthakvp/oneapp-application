import 'dart:convert';

EcomSubCategoryModel ecomSubCategoryModelFromJson(String str) =>
    EcomSubCategoryModel.fromJson(json.decode(str));

class EcomSubCategoryModel {
  bool? success;
  String? message;
  List<SubCategory>? subCategories;
  int? totalPage;

  EcomSubCategoryModel({
    this.success,
    this.message,
    this.subCategories,
    this.totalPage,
  });

  factory EcomSubCategoryModel.fromJson(Map<String, dynamic> json) =>
      EcomSubCategoryModel(
        success: json["success"],
        message: json["message"],
        subCategories: List<SubCategory>.from(
            json["subCategories"].map((x) => SubCategory.fromJson(x))),
        totalPage: json["totalPage"],
      );
}

class SubCategory {
  String? id;
  String? name;
  String? image;
  String? description;
  DateTime? createdAt;

  SubCategory({
    this.id,
    this.name,
    this.description,
    this.createdAt,
    this.image,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        id: json["_id"],
        image: json["image"],
        name: json["name"],
        description: json["description"],
        createdAt: DateTime.parse(json["createdAt"]),
      );
}
