import 'dart:convert';

EcomSearchModel ecomSearchModelFromJson(String str) =>
    EcomSearchModel.fromJson(json.decode(str));

class EcomSearchModel {
  bool? success;
  String? message;
  List<RecentSearch>? recentSearch;
  List<Section>? sections;
  List<Recommended>? recommended;

  EcomSearchModel({
    this.success,
    this.message,
    this.recentSearch,
    this.sections,
    this.recommended,
  });

  factory EcomSearchModel.fromJson(Map<String, dynamic> json) =>
      EcomSearchModel(
        success: json["success"],
        message: json["message"],
        recentSearch: List<RecentSearch>.from(
            json["recentSearch"].map((x) => RecentSearch.fromJson(x))),
        sections: List<Section>.from(
            json["sections"].map((x) => Section.fromJson(x))),
        recommended: List<Recommended>.from(
            json["recommended"].map((x) => Recommended.fromJson(x))),
      );
}

class RecentSearch {
  String? id;
  String? userId;
  String? search;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  RecentSearch({
    this.id,
    this.userId,
    this.search,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory RecentSearch.fromJson(Map<String, dynamic> json) => RecentSearch(
        id: json["_id"],
        userId: json["userId"],
        search: json["search"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );
}

class Recommended {
  String? id;
  String? name;
  String? description;
  List<String>? images;
  double? price;
  double? offerPrice;

  Recommended({
    this.id,
    this.name,
    this.description,
    this.images,
    this.price,
    this.offerPrice,
  });

  factory Recommended.fromJson(Map<String, dynamic> json) => Recommended(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        images: List<String>.from(json["images"].map((x) => x)),
        price: json["price"].toDouble(),
        offerPrice: json["offerPrice"].toDouble(),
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

  Section({
    this.id,
    this.name,
    this.description,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.image,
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
      );
}
