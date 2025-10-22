import 'dart:convert';

EcomProductDetailModel ecomProductDetailModelFromJson(String str) => EcomProductDetailModel.fromJson(json.decode(str));

class EcomProductDetailModel {
  bool? success;
  String? message;
  ProductDetail? data;
  bool? isAddedWishList;

  EcomProductDetailModel({
    this.success,
    this.message,
    this.data,
    this.isAddedWishList,
  });

  factory EcomProductDetailModel.fromJson(Map<String, dynamic> json) => EcomProductDetailModel(
        success: json["success"],
        message: json["message"],
        data: ProductDetail.fromJson(json["data"]),
        isAddedWishList: json["isAddedWishList"],
      );
}

class ProductDetail {
  List<String>? images;
  String? name;
  String? description;
  double? price;
  double? offerPrice;
  double? offerPercentage;
  List<Specification>? specification;
  String? returnPolicy;
  Brand? brand;
  bool? isReturn;
  int? returnDuration;
  List<dynamic>? reviews;
  List<ProductSize>? sizes;
  List<Variant>? variants;

  ProductDetail({
    this.images,
    this.name,
    this.description,
    this.price,
    this.offerPrice,
    this.offerPercentage,
    this.specification,
    this.returnPolicy,
    this.brand,
    this.isReturn,
    this.returnDuration,
    this.reviews,
    this.sizes,
    this.variants,
  });

  factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
        images: List<String>.from(json["images"].map((x) => x)),
        name: json["name"],
        description: json["description"],
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
        offerPercentage: json["offerPercentage"].toDouble(),
        specification: List<Specification>.from(json["specification"].map((x) => Specification.fromJson(x))),
        returnPolicy: json["returnPolicy"],
        brand: Brand.fromJson(json["brand"]),
        isReturn: json["isReturn"],
        returnDuration: json["returnDuration"],
        reviews: List<dynamic>.from(json["reviews"].map((x) => x)),
        sizes: List<ProductSize>.from(json["sizes"].map((x) => ProductSize.fromJson(x))),
        variants: List<Variant>.from(json["variants"].map((x) => Variant.fromJson(x))),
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

class ProductSize {
  String? size;
  double? price;
  double? offerPrice;
  int? quantity;
  double? weight;
  String? weightUnit;
  double? offerPercentage;
  String? id;
  bool? isAddedCart;

  ProductSize({
    this.size,
    this.price,
    this.offerPrice,
    this.quantity,
    this.weight,
    this.weightUnit,
    this.offerPercentage,
    this.id,
    this.isAddedCart,
  });

  factory ProductSize.fromJson(Map<String, dynamic> json) => ProductSize(
        size: json["size"],
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
        quantity: json["quantity"],
        weight: json["weight"].toDouble(),
        weightUnit: json["weightUnit"],
        offerPercentage: json["offerPercentage"].toDouble(),
        id: json["_id"],
        isAddedCart: json["isAddedCart"],
      );
}

class Specification {
  String? title;
  String? solution;
  String? id;

  Specification({
    this.title,
    this.solution,
    this.id,
  });

  factory Specification.fromJson(Map<String, dynamic> json) => Specification(
        title: json["title"],
        solution: json["solution"],
        id: json["_id"],
      );
}

class Variant {
  List<String>? images;
  String? variantId;

  Variant({
    this.images,
    this.variantId,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        images: List<String>.from(json["images"].map((x) => x)),
        variantId: json["variantId"],
      );
}
