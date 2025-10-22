import 'dart:convert';

EcomCartModel ecomCartModelFromJson(String str) => EcomCartModel.fromJson(json.decode(str));

class EcomCartModel {
  bool? success;
  String? message;
  List<EcomCart>? cart;
  num? subTotal;
  num? offerPrice;
  dynamic shippingCharge;
  dynamic tax;
  dynamic discount;
  dynamic couponDiscount;
  num? total;
  CouponData? couponData;
  int? userWalletAmount;

  EcomCartModel({
    this.success,
    this.message,
    this.cart,
    this.subTotal,
    this.offerPrice,
    this.shippingCharge,
    this.tax,
    this.discount,
    this.couponDiscount,
    this.total,
    this.couponData,
    this.userWalletAmount,
  });

  factory EcomCartModel.fromJson(Map<String, dynamic> json) => EcomCartModel(
        success: json["success"],
        message: json["message"],
        cart: List<EcomCart>.from(json["cart"].map((x) => EcomCart.fromJson(x))),
        subTotal: json["subTotal"],
        offerPrice: json["offerPrice"],
        shippingCharge: json["shippingCharge"],
        tax: json["tax"],
        discount: json["discount"],
        couponDiscount: json["couponDiscount"],
        total: json["total"],
        couponData: json["couponData"] == null ? null : CouponData.fromJson(json["couponData"]),
        userWalletAmount: json["userWalletAmount"],
      );
}

class EcomCart {
  String? productId;
  String? sizeId;
  String? name;
  List<String>? images;
  String? size;
  num? price;
  num? offerPrice;
  num? tax;
  num? quantity;
  num? availableStock;
  bool? isAvailable;
  String? message;

  EcomCart({
    this.productId,
    this.sizeId,
    this.name,
    this.images,
    this.size,
    this.price,
    this.offerPrice,
    this.tax,
    this.quantity,
    this.availableStock,
    this.isAvailable,
    this.message,
  });

  factory EcomCart.fromJson(Map<String, dynamic> json) => EcomCart(
        productId: json["productId"],
        sizeId: json["sizeId"],
        name: json["name"],
        images: List<String>.from(json["images"].map((x) => x)),
        size: json["size"],
        price: json["price"],
        offerPrice: json["offerPrice"],
        tax: json["tax"],
        quantity: json["quantity"],
        availableStock: json["availableStock"],
        isAvailable: json["isAvailable"],
        message: json["message"],
      );
}

class CouponData {
  String? id;
  String? couponName;
  int? minimumPrice;
  String? description;
  int? useCountPerUser;
  int? maximumUsers;
  int? discount;
  String? discountType;
  DateTime? startDate;
  DateTime? endDate;
  bool? isShowInUser;
  String? createdBy;
  String? vendorId;
  int? totalUsageCount;
  List<String>? usedUsers;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  CouponData({
    this.id,
    this.couponName,
    this.minimumPrice,
    this.description,
    this.useCountPerUser,
    this.maximumUsers,
    this.discount,
    this.discountType,
    this.startDate,
    this.endDate,
    this.isShowInUser,
    this.createdBy,
    this.vendorId,
    this.totalUsageCount,
    this.usedUsers,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CouponData.fromJson(Map<String, dynamic> json) => CouponData(
        id: json["_id"],
        couponName: json["couponName"],
        minimumPrice: json["minimumPrice"],
        description: json["description"],
        useCountPerUser: json["useCountPerUser"],
        maximumUsers: json["maximumUsers"],
        discount: json["discount"],
        discountType: json["discountType"],
        startDate: json["startDate"] == null ? null : DateTime.parse(json["startDate"]),
        endDate: json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        isShowInUser: json["isShowInUser"],
        createdBy: json["createdBy"],
        vendorId: json["vendorId"],
        totalUsageCount: json["totalUsageCount"],
        usedUsers: json["usedUsers"] == null ? [] : List<String>.from(json["usedUsers"]!.map((x) => x)),
        isDeleted: json["isDeleted"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "couponName": couponName,
        "minimumPrice": minimumPrice,
        "description": description,
        "useCountPerUser": useCountPerUser,
        "maximumUsers": maximumUsers,
        "discount": discount,
        "discountType": discountType,
        "startDate": startDate?.toIso8601String(),
        "endDate": endDate?.toIso8601String(),
        "isShowInUser": isShowInUser,
        "createdBy": createdBy,
        "vendorId": vendorId,
        "totalUsageCount": totalUsageCount,
        "usedUsers": usedUsers == null ? [] : List<dynamic>.from(usedUsers!.map((x) => x)),
        "isDeleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
