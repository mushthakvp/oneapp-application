// To parse this JSON data, do
//
//     final ecomWishlistModel = ecomWishlistModelFromJson(jsonString);

import 'dart:convert';

EcomWishlistModel ecomWishlistModelFromJson(String str) =>
    EcomWishlistModel.fromJson(json.decode(str));

class EcomWishlistModel {
  bool? success;
  List<WishList>? wishList;
  int? total;
  int? totalPages;

  EcomWishlistModel({
    this.success,
    this.wishList,
    this.total,
    this.totalPages,
  });

  factory EcomWishlistModel.fromJson(Map<String, dynamic> json) =>
      EcomWishlistModel(
        success: json["success"],
        wishList: List<WishList>.from(
            json["wishList"].map((x) => WishList.fromJson(x))),
        total: json["total"],
        totalPages: json["totalPages"],
      );
}

class WishList {
  String? id;
  ProductId? productId;

  WishList({
    this.id,
    this.productId,
  });

  factory WishList.fromJson(Map<String, dynamic> json) => WishList(
        id: json["_id"],
        productId: ProductId.fromJson(json["productId"]),
      );
}

class ProductId {
  String? id;
  String? name;
  String? description;
  double? price;
  double? offerPrice;
  List<String>? images;

  ProductId({
    this.id,
    this.name,
    this.description,
    this.price,
    this.offerPrice,
    this.images,
  });

  factory ProductId.fromJson(Map<String, dynamic> json) => ProductId(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
        images: List<String>.from(json["images"].map((x) => x)),
      );
}
