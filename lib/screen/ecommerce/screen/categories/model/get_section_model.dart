import '../../home/model/ecom_home_data_model.dart';

class GetSectionModel {
  bool? success;
  String? message;
  List<Section>? sections;
  int? totalPages;

  GetSectionModel({
    this.success,
    this.message,
    this.sections,
    this.totalPages,
  });

  factory GetSectionModel.fromJson(Map<String, dynamic> json) =>
      GetSectionModel(
        success: json["success"],
        message: json["message"],
        sections: json["sections"] == null
            ? []
            : List<Section>.from(
                json["sections"]!.map((x) => Section.fromJson(x)),
              ),
        totalPages: json["totalPages"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "sections": sections == null
            ? []
            : List<dynamic>.from(sections!.map((x) => x.toJson())),
        "totalPages": totalPages,
      };
}
