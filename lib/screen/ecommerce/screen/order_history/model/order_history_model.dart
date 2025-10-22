import 'dart:convert';

EcomOrderHistoryModel ecomOrderHistoryModelFromJson(String str) =>
    EcomOrderHistoryModel.fromJson(json.decode(str));

class EcomOrderHistoryModel {
  bool? success;
  List<Order>? orders;
  List<int>? availableYears;
  Pagination? pagination;

  EcomOrderHistoryModel({
    this.success,
    this.orders,
    this.availableYears,
    this.pagination,
  });

  factory EcomOrderHistoryModel.fromJson(Map<String, dynamic> json) =>
      EcomOrderHistoryModel(
        success: json["success"],
        orders: List<Order>.from(json["orders"].map((x) => Order.fromJson(x))),
        availableYears: List<int>.from(json["availableYears"].map((x) => x)),
        pagination: Pagination.fromJson(json["pagination"]),
      );
}

class Order {
  String? orderDate;
  List<Item>? items;

  Order({
    this.orderDate,
    this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        orderDate: json["orderDate"],
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
      );
}

class Item {
  String? orderId;
  Product? product;

  Item({
    this.orderId,
    this.product,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        orderId: json["orderId"],
        product: Product.fromJson(json["product"]),
      );
}

class Product {
  String? name;
  String? image;
  double? price;
  double? offerPrice;
  String? status;

  bool? isReturned;

  Product({
    this.name,
    this.image,
    this.price,
    this.offerPrice,
    this.status,
    this.isReturned,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        image: json["image"],
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
        status: json["status"],
        isReturned: json["isReturned"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "image": image,
        "price": price,
        "offerPrice": offerPrice,
        "status": status,
        "isReturned": isReturned,
      };
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalOrders;
  bool? hasMore;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalOrders,
    this.hasMore,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["currentPage"],
        totalPages: json["totalPages"],
        totalOrders: json["totalOrders"],
        hasMore: json["hasMore"],
      );

  Map<String, dynamic> toJson() => {
        "currentPage": currentPage,
        "totalPages": totalPages,
        "totalOrders": totalOrders,
        "hasMore": hasMore,
      };
}
