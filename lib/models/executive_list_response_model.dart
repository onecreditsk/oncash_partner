
import 'dart:convert';

ExecutiveResponseModel executiveResponseModelFromJson(String str) => ExecutiveResponseModel.fromJson(json.decode(str));

String executiveResponseModelToJson(ExecutiveResponseModel data) => json.encode(data.toJson());

class ExecutiveResponseModel {
  bool? success;
  List<Datum>? data;

  ExecutiveResponseModel({
    this.success,
    this.data,
  });

  ExecutiveResponseModel copyWith({
    bool? success,
    List<Datum>? data,
  }) =>
      ExecutiveResponseModel(
        success: success ?? this.success,
        data: data ?? this.data,
      );

  factory ExecutiveResponseModel.fromJson(Map<String, dynamic> json) => ExecutiveResponseModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  String? name;
  String? phoneNo;
  String? image;

  Datum({
    this.id,
    this.name,
    this.phoneNo,
    this.image,
  });

  Datum copyWith({
    int? id,
    String? name,
    String? phoneNo,
    String? image,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        phoneNo: phoneNo ?? this.phoneNo,
        image: image ?? this.image,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    phoneNo: json["phone_no"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "phone_no": phoneNo,
    "image": image,
  };
}
