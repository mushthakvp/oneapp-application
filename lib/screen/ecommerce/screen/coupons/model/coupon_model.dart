import 'dart:convert';

EcomCouponModel ecomCouponModelFromJson(String str) =>
    EcomCouponModel.fromJson(json.decode(str));

class EcomCouponModel {
  bool? success;
  String? message;
  List<EcomCoupon>? coupons;
  int? totalPages;
  int? totalCoupons;
  int? currentPage;

  EcomCouponModel({
    this.success,
    this.message,
    this.coupons,
    this.totalPages,
    this.totalCoupons,
    this.currentPage,
  });

  factory EcomCouponModel.fromJson(Map<String, dynamic> json) =>
      EcomCouponModel(
        success: json["success"],
        message: json["message"],
        coupons: List<EcomCoupon>.from(
            json["coupons"].map((x) => EcomCoupon.fromJson(x))),
        totalPages: json["totalPages"],
        totalCoupons: json["totalCoupons"],
        currentPage: json["currentPage"],
      );
}

class EcomCoupon {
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
  // List<String>? usedUsers;
  bool? isDeleted;

  EcomCoupon({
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
    // this.usedUsers,
    this.isDeleted,
  });

  factory EcomCoupon.fromJson(Map<String, dynamic> json) => EcomCoupon(
        id: json["_id"],
        couponName: json["couponName"],
        minimumPrice: json["minimumPrice"],
        description: json["description"],
        useCountPerUser: json["useCountPerUser"],
        maximumUsers: json["maximumUsers"],
        discount: json["discount"],
        discountType: json["discountType"],
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        isShowInUser: json["isShowInUser"],
        createdBy: json["createdBy"],
        vendorId: json["vendorId"],
        totalUsageCount: json["totalUsageCount"],
        // usedUsers: List<String>.from(json["usedUsers"].map((x) => x)),
        isDeleted: json["isDeleted"],
      );
}
