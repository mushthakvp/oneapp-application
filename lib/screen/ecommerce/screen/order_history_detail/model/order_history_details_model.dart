import 'dart:convert';

EcomOrderDetailModel ecomOrderModelFromJson(String str) =>
    EcomOrderDetailModel.fromJson(json.decode(str));

class EcomOrderDetailModel {
  bool? success;
  Order? order;
  bool? isReturned;
  EcomOrderDetailModelShippingAddress? shippingAddress;

  EcomOrderDetailModel({
    this.success,
    this.order,
    this.isReturned,
    this.shippingAddress,
  });

  factory EcomOrderDetailModel.fromJson(Map<String, dynamic> json) =>
      EcomOrderDetailModel(
        success: json["success"],
        order: Order.fromJson(json["order"]),
        isReturned: json["isReturned"],
        shippingAddress: EcomOrderDetailModelShippingAddress.fromJson(
            json["shippingAddress"]),
      );
}

class Order {
  String? id;
  String? orderId;
  String? productName;
  num? quantity;
  List<String>? images;
  num? price;
  num? offerPrice;
  num? discount;
  num? tax;
  num? couponDiscount;
  num? total;
  String? orderStatus;

  Order({
    this.id,
    this.orderId,
    this.productName,
    this.quantity,
    this.images,
    this.price,
    this.offerPrice,
    this.discount,
    this.tax,
    this.couponDiscount,
    this.total,
    this.orderStatus,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json["_id"],
        orderId: json["orderId"],
        productName: json["productName"],
        quantity: json["quantity"],
        images: List<String>.from(json["images"].map((x) => x)),
        price: json["price"],
        offerPrice: json["offerPrice"],
        discount: json["discount"],
        tax: json["tax"],
        couponDiscount: json["couponDiscount"],
        total: json["total"],
        orderStatus: json["orderStatus"],
      );
}

class EcomOrderDetailModelShippingAddress {
  String? id;
  ShippingAddressShippingAddress? shippingAddress;

  EcomOrderDetailModelShippingAddress({
    this.id,
    this.shippingAddress,
  });

  factory EcomOrderDetailModelShippingAddress.fromJson(
          Map<String, dynamic> json) =>
      EcomOrderDetailModelShippingAddress(
        id: json["_id"],
        shippingAddress:
            ShippingAddressShippingAddress.fromJson(json["shippingAddress"]),
      );
}

class ShippingAddressShippingAddress {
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
  num? v;

  ShippingAddressShippingAddress({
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

  factory ShippingAddressShippingAddress.fromJson(Map<String, dynamic> json) =>
      ShippingAddressShippingAddress(
        id: json["_id"],
        userId: json["userId"],
        title: json["title"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"],
        city: json["city"],
        state: json["state"],
        pinCode: json["pinCode"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );
}
