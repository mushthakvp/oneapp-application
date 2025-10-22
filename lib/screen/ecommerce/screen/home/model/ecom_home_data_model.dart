// To parse this JSON data, do
//
//     final ecomHomeDataModel = ecomHomeDataModelFromJson(jsonString);

import 'dart:convert';

import '../../search/model/ecom_search_product_model.dart';

EcomHomeDataModel ecomHomeDataModelFromJson(String str) =>
    EcomHomeDataModel.fromJson(json.decode(str));

class EcomHomeDataModel {
  bool? success;
  String? message;
  List<Section>? sections;
  List<EcomBanner>? banners;
  List<EcomProduct>? products;
  ShippingAddress? shippingAddress;
  List<Section>? topBrands;
  List<EcomProduct>? topSellingProducts;

  EcomHomeDataModel({
    this.success,
    this.message,
    this.sections,
    this.banners,
    this.products,
    this.shippingAddress,
    this.topBrands,
    this.topSellingProducts,
  });

  factory EcomHomeDataModel.fromJson(Map<String, dynamic> json) =>
      EcomHomeDataModel(
        success: json["success"],
        message: json["message"],
        sections: List<Section>.from(
            json["sections"].map((x) => Section.fromJson(x))),
        banners: List<EcomBanner>.from(
            json["banners"].map((x) => EcomBanner.fromJson(x))),
        products: List<EcomProduct>.from(
            json["products"].map((x) => EcomProduct.fromJson(x))),
        shippingAddress: ShippingAddress.fromJson(json["shippingAddress"]),
        topBrands: List<Section>.from(
            json["topBrands"].map((x) => Section.fromJson(x))),
        topSellingProducts: List<EcomProduct>.from(
            json["topSellingProducts"].map((x) => EcomProduct.fromJson(x))),
      );
}

class Section {
  String? id;
  String? name;
  String? description;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? image;
  bool? isCategory;

  Section({
    this.id,
    this.name,
    this.description,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.image,
    this.isCategory,
  });

  factory Section.fromJson(Map<String, dynamic> json) => Section(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        isDeleted: json["isDeleted"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        image: json["image"],
        isCategory: json["isCategory"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
        "isDeleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "image": image,
        "isCategory": isCategory,
      };
}

class ShippingAddress {
  String? address;

  ShippingAddress({
    this.address,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      ShippingAddress(
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "address": address,
      };
}

class EcomBanner {
  String? id;
  String? field;
  String? section;
  String? category;
  String? subCategory;
  String? product;
  String? image;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  num? v;

  EcomBanner({
    this.id,
    this.field,
    this.section,
    this.category,
    this.subCategory,
    this.product,
    this.image,
    this.startDate,
    this.endDate,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory EcomBanner.fromJson(Map<String, dynamic> json) => EcomBanner(
        id: json["_id"],
        field: json["field"],
        section: json["section"] ?? '',
        category: json["category"] ?? '',
        subCategory: json["subCategory"] ?? '',
        product: json["product"] ?? '',
        image: json["image"],
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );
}
