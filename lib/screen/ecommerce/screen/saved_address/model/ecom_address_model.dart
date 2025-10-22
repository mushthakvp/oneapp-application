import 'dart:convert';

EcomAddressModel ecomAddressModelFromJson(String str) =>
    EcomAddressModel.fromJson(json.decode(str));

class EcomAddressModel {
  bool? success;
  String? message;
  List<ShippingAddress>? shippingAddress;
  int? totalPage;

  EcomAddressModel({
    this.success,
    this.message,
    this.shippingAddress,
    this.totalPage,
  });

  factory EcomAddressModel.fromJson(Map<String, dynamic> json) =>
      EcomAddressModel(
        success: json["success"],
        message: json["message"],
        shippingAddress: List<ShippingAddress>.from(
            json["shippingAddress"].map((x) => ShippingAddress.fromJson(x))),
        totalPage: json["totalPage"],
      );
}

class ShippingAddress {
  String? id;
  String? title;
  String? name;
  String? phone;
  String? address;
  String? city;
  String? state;
  String? pinCode;
  DateTime? createdAt;

  ShippingAddress({
    this.id,
    this.title,
    this.name,
    this.phone,
    this.address,
    this.city,
    this.state,
    this.pinCode,
    this.createdAt,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      ShippingAddress(
        id: json["_id"],
        title: json["title"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"],
        city: json["city"],
        state: json["state"],
        pinCode: json["pinCode"],
        createdAt: DateTime.parse(json["createdAt"]),
      );
}
