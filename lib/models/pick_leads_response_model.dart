import 'dart:convert';

PickLeadsResponseModel pickLeadsResponseModelFromJson(String str) =>
    PickLeadsResponseModel.fromJson(json.decode(str));

String pickLeadsResponseModelToJson(PickLeadsResponseModel data) =>
    json.encode(data.toJson());

class PickLeadsResponseModel {
  bool? success;
  List<Datum>? data;
  List<String>? vendorCategories;

  PickLeadsResponseModel({
    this.success,
    this.data,
    this.vendorCategories,
  });

  factory PickLeadsResponseModel.fromJson(Map<String, dynamic> json) => PickLeadsResponseModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    vendorCategories: json["vendor_categories"] == null
        ? []
        : List<String>.from(json["vendor_categories"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "vendor_categories": vendorCategories == null ? [] : List<dynamic>.from(vendorCategories!.map((x) => x)),
  };
}

class Datum {
  String? orderId;
  ItemName? itemName;
  String? capacity;
  int? price; // ← string in JSON
  Model? model;
  User? user;
  Shipping? shipping;
  String? city;

  Datum({
    this.orderId,
    this.itemName,
    this.capacity,
    this.price,
    this.model,
    this.user,
    this.shipping,
    this.city,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    orderId: json["order_id"],
    itemName: json["item_name"] == null ? null : ItemName.fromJson(json["item_name"]),
    capacity: json["capacity"],
    price: json["price"],
    model: json["model"] == null ? null : Model.fromJson(json["model"]),
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    shipping: json["shipping"] == null ? null : Shipping.fromJson(json["shipping"]),
    city: json["city"],
  );

  Map<String, dynamic> toJson() => {
    "order_id": orderId,
    "item_name": itemName?.toJson(),
    "capacity": capacity,
    "price": price,
    "model": model?.toJson(),
    "user": user?.toJson(),
    "shipping": shipping?.toJson(),
    "city": city,
  };
}

class ItemName {
  Map<String, String>? processedAnswers;
  List<YesQuestionDetail>? yesQuestionDetails;
  List<QaDetail>? qaDetails;

  ItemName({

    this.processedAnswers,
    this.yesQuestionDetails,

    this.qaDetails,

  });

  factory ItemName.fromJson(Map<String, dynamic> json) => ItemName(

    processedAnswers: json["processed_answers"] == null
        ? null
        : Map.from(json["processed_answers"]!).map((k, v) => MapEntry<String, String>(k, v.toString())),
    yesQuestionDetails: json["yes_question_details"] == null
        ? []
        : List<YesQuestionDetail>.from(json["yes_question_details"]!.map((x) => YesQuestionDetail.fromJson(x))),
    qaDetails: json["qa_details"] == null
        ? []
        : List<QaDetail>.from(json["qa_details"]!.map((x) => QaDetail.fromJson(x))),

  );

  Map<String, dynamic> toJson() => {

    "processed_answers": processedAnswers,
    "yes_question_details": yesQuestionDetails == null ? [] : List<dynamic>.from(yesQuestionDetails!.map((x) => x.toJson())),
    "qa_details": qaDetails == null ? [] : List<dynamic>.from(qaDetails!.map((x) => x.toJson())),

  };
}

class QaDetail {
  int? questionId;
  String? questionName;
  String? originalAnswer;
  String? processedAnswer;

  QaDetail({
    this.questionId,
    this.questionName,
    this.originalAnswer,
    this.processedAnswer,
  });

  factory QaDetail.fromJson(Map<String, dynamic> json) => QaDetail(
    questionId: json["question_id"],
    questionName: json["question_name"],
    originalAnswer: json["original_answer"],
    processedAnswer: json["processed_answer"],
  );

  Map<String, dynamic> toJson() => {
    "question_id": questionId,
    "question_name": questionName,
    "original_answer": originalAnswer,
    "processed_answer": processedAnswer,
  };
}

class YesQuestionDetail {
  int? questionId;
  String? questionName;
  List<FieldsProcessed>? fieldsProcessed;

  YesQuestionDetail({
    this.questionId,
    this.questionName,
    this.fieldsProcessed,
  });

  factory YesQuestionDetail.fromJson(Map<String, dynamic> json) => YesQuestionDetail(
    questionId: json["question_id"],
    questionName: json["question_name"],
    fieldsProcessed: json["fields_processed"] == null
        ? []
        : List<FieldsProcessed>.from(json["fields_processed"]!.map((x) => FieldsProcessed.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "question_id": questionId,
    "question_name": questionName,
    "fields_processed": fieldsProcessed == null ? [] : List<dynamic>.from(fieldsProcessed!.map((x) => x.toJson())),
  };
}

class FieldsProcessed {
  bool? hasData;
  List<String>? selectedValues;
  String? fieldName;
  String? warning;

  FieldsProcessed({
    this.hasData,
    this.selectedValues,
    this.fieldName,
    this.warning,
  });

  factory FieldsProcessed.fromJson(Map<String, dynamic> json) => FieldsProcessed(

    hasData: json["has_data"],

    selectedValues: json["selected_values"] == null ? [] : List<String>.from(json["selected_values"]!.map((x) => x)),
    fieldName: json["field_name"],
    warning: json["warning"],
  );

  Map<String, dynamic> toJson() => {

    "has_data": hasData,
    "selected_values": selectedValues,
    "field_name": fieldName,
    "warning": warning,
  };
}



class Model {
  String? title;
  String? modelImg;

  Model({this.title, this.modelImg, });

  factory Model.fromJson(Map<String, dynamic> json) => Model(
    title: json["title"],
    modelImg: json["model_img"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "model_img": modelImg,
  };
}

class Shipping {
  String? pickupDate;
  String? pickupTime;

  Shipping({this.pickupDate, this.pickupTime});

  factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
    pickupDate: json["pickup_date"],
    pickupTime: json["pickup_time"],
  );

  Map<String, dynamic> toJson() => {
    "pickup_date": pickupDate,
    "pickup_time": pickupTime,
  };
}

class User {
  String? name;

  User({this.name});

  factory User.fromJson(Map<String, dynamic> json) => User(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}