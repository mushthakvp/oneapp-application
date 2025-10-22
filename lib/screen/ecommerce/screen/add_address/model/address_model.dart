class AddressModel {
  bool? success;
  String? message;
  List<ShippingAddress>? shippingAddress;
  int? totalPage;
  int? currentPage;

  AddressModel({
    this.success,
    this.message,
    this.shippingAddress,
    this.totalPage,
    this.currentPage,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        success: json["success"],
        message: json["message"],
        shippingAddress: json["shippingAddress"] == null
            ? []
            : List<ShippingAddress>.from(json["shippingAddress"]!
                .map((x) => ShippingAddress.fromJson(x))),
        totalPage: json["totalPage"],
        currentPage: json["currentPage"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "shippingAddress": shippingAddress == null
            ? []
            : List<dynamic>.from(shippingAddress!.map((x) => x.toJson())),
        "totalPage": totalPage,
        "currentPage": currentPage,
      };
}

class ShippingAddress {
  String? id;
  String? userId;
  String? title;
  String? name;
  String? phone;
  String? address;
  String? city;
  String? state;
  String? pinCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  ShippingAddress({
    this.id,
    this.userId,
    this.title,
    this.name,
    this.phone,
    this.address,
    this.city,
    this.state,
    this.pinCode,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      ShippingAddress(
        id: json["_id"],
        userId: json["userId"],
        title: json["title"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"],
        city: json["city"],
        state: json["state"],
        pinCode: json["pinCode"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "title": title,
        "name": name,
        "phone": phone,
        "address": address,
        "city": city,
        "state": state,
        "pinCode": pinCode,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
