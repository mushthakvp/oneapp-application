// To parse this JSON data, do
//
//     final ecomSearchProductModel = ecomSearchProductModelFromJson(jsonString);

import 'dart:convert';

EcomSearchProductModel ecomSearchProductModelFromJson(String str) =>
    EcomSearchProductModel.fromJson(json.decode(str));

class EcomSearchProductModel {
  bool? success;
  String? message;
  List<EcomProduct>? products;
  int? totalPages;

  EcomSearchProductModel({
    this.success,
    this.message,
    this.products,
    this.totalPages,
  });

  factory EcomSearchProductModel.fromJson(Map<String, dynamic> json) =>
      EcomSearchProductModel(
        success: json["success"],
        message: json["message"],
        products: List<EcomProduct>.from(
            json["products"].map((x) => EcomProduct.fromJson(x))),
        totalPages: json["totalPages"],
      );
}

class EcomProduct {
  String? id;
  String? name;
  String? description;
  List<String>? images;
  double? price;
  double? offerPrice;

  EcomProduct({
    this.id,
    this.name,
    this.description,
    this.images,
    this.price,
    this.offerPrice,
  });

  factory EcomProduct.fromJson(Map<String, dynamic> json) => EcomProduct(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        images: List<String>.from(json["images"].map((x) => x)),
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
      );
}
