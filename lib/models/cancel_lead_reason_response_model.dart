// To parse this JSON data, do
//
//     final cancelLeadReasonResponseModel = cancelLeadReasonResponseModelFromJson(jsonString);

import 'dart:convert';

CancelLeadReasonResponseModel cancelLeadReasonResponseModelFromJson(String str) => CancelLeadReasonResponseModel.fromJson(json.decode(str));

String cancelLeadReasonResponseModelToJson(CancelLeadReasonResponseModel data) => json.encode(data.toJson());

class CancelLeadReasonResponseModel {
  bool? success;
  List<Datum>? data;

  CancelLeadReasonResponseModel({
    this.success,
    this.data,
  });

  CancelLeadReasonResponseModel copyWith({
    bool? success,
    List<Datum>? data,
  }) =>
      CancelLeadReasonResponseModel(
        success: success ?? this.success,
        data: data ?? this.data,
      );

  factory CancelLeadReasonResponseModel.fromJson(Map<String, dynamic> json) => CancelLeadReasonResponseModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? id;
  String? reason;

  Datum({
    this.id,
    this.reason,
  });

  Datum copyWith({
    String? id,
    String? reason,
  }) =>
      Datum(
        id: id ?? this.id,
        reason: reason ?? this.reason,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    reason: json["reason"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "reason": reason,
  };
}
