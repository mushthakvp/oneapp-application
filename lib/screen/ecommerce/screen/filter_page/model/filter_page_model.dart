import 'dart:convert';

EcomFilterPageModel ecomFilterPageModelFromJson(String str) =>
    EcomFilterPageModel.fromJson(json.decode(str));

class EcomFilterPageModel {
  bool? success;
  String? message;
  List<Brand>? brands;
  List<String>? sizes;
  List<FilterColor>? colors;

  EcomFilterPageModel({
    this.success,
    this.message,
    this.brands,
    this.sizes,
    this.colors,
  });

  factory EcomFilterPageModel.fromJson(Map<String, dynamic> json) =>
      EcomFilterPageModel(
        success: json["success"],
        message: json["message"],
        brands: List<Brand>.from(json["brands"].map((x) => Brand.fromJson(x))),
        sizes: List<String>.from(json["sizes"].map((x) => x)),
        colors: List<FilterColor>.from(
            json["colors"].map((x) => FilterColor.fromJson(x))),
      );
}

class Brand {
  String? id;
  String? name;
  String? image;
  String? description;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Brand({
    this.id,
    this.name,
    this.image,
    this.description,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["_id"],
        name: json["name"],
        image: json["image"],
        description: json["description"],
        isDeleted: json["isDeleted"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );
}

class FilterColor {
  String? color;
  String? colorCode;

  FilterColor({
    this.color,
    this.colorCode,
  });

  factory FilterColor.fromJson(Map<String, dynamic> json) => FilterColor(
        color: json["color"],
        colorCode: json["colorCode"],
      );
}
