import 'dart:convert';

EcomOrderTrackingStatusModel ecomOrderTrackingStatusModelFromJson(String str) =>
    EcomOrderTrackingStatusModel.fromJson(json.decode(str));

class EcomOrderTrackingStatusModel {
  bool? success;
  List<Info>? info;

  EcomOrderTrackingStatusModel({
    this.success,
    this.info,
  });

  factory EcomOrderTrackingStatusModel.fromJson(Map<String, dynamic> json) =>
      EcomOrderTrackingStatusModel(
        success: json["success"],
        info: List<Info>.from(json["info"].map((x) => Info.fromJson(x))),
      );
}

class Info {
  String? status;
  DateTime? date;
  String? id;

  Info({
    this.status,
    this.date,
    this.id,
  });

  factory Info.fromJson(Map<String, dynamic> json) => Info(
        status: json["status"],
        date: DateTime.parse(json["date"]),
        id: json["_id"],
      );
}
