
import 'dart:convert';

LiveLeadsResponseModel liveLeadsResponseModelFromJson(String str) => LiveLeadsResponseModel.fromJson(json.decode(str));

String liveLeadsResponseModelToJson(LiveLeadsResponseModel data) => json.encode(data.toJson());

class LiveLeadsResponseModel {
  bool? success;
  List<LiveData>? data;

  LiveLeadsResponseModel({
    this.success,
    this.data,
  });

  factory LiveLeadsResponseModel.fromJson(Map<String, dynamic> json) => LiveLeadsResponseModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<LiveData>.from(json["data"]!.map((x) => LiveData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class LiveData {
  String? orderId;
  String? phoneNo;
  String? alternatePhone;
  List<Summary>? summary;
  ItemName? itemName;
  AllDetails? allDetails;
  String? capacity;
  int? isSeen;
  String? orderStatus;
  int? price;
  Model? model;
  User? user;
  Employee? employee;
  Shipping? shipping;
  PaymentDetails? paymentDetails;
  String? city;

  LiveData({
    this.orderId,
    this.phoneNo,
    this.alternatePhone,
    this.summary,
    this.itemName,
    this.allDetails,
    this.capacity,
    this.isSeen,
    this.orderStatus,
    this.price,
    this.model,
    this.user,
    this.employee,
    this.shipping,
    this.paymentDetails,
    this.city,
  });

  factory LiveData.fromJson(Map<String, dynamic> json) => LiveData(
    orderId: json["order_id"],
    phoneNo: json["phone_no"],
    alternatePhone: json["alternate_phone"],
    summary: json["summary"] == null ? [] : List<Summary>.from(json["summary"]!.map((x) => Summary.fromJson(x))),
    itemName: json["item_name"] == null ? null : ItemName.fromJson(json["item_name"]),
    allDetails: json["all_details"] == null || json["all_details"] is! Map<String, dynamic>
        ? null
        : AllDetails.fromJson(json["all_details"] as Map<String, dynamic>),
    capacity: json["capacity"],
    isSeen: json["is_seen"],
    orderStatus: json["order_status"],
    price: json["price"],
    model: json["model"] == null ? null : Model.fromJson(json["model"]),
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    employee: json["employee"] == null ? null : Employee.fromJson(json["employee"]),
    shipping: json["shipping"] == null ? null : Shipping.fromJson(json["shipping"]),
    paymentDetails: json["payment_details"] == null ? null : PaymentDetails.fromJson(json["payment_details"]),
    city: json["city"],
  );

  Map<String, dynamic> toJson() => {
    "order_id": orderId,
    "phone_no": phoneNo,
    "alternate_phone": alternatePhone,
    "summary": summary == null ? [] : List<dynamic>.from(summary!.map((x) => x.toJson())),
    "item_name": itemName?.toJson(),
    "all_details": allDetails?.toJson(),
    "capacity": capacity,
    "is_seen": isSeen,
    "order_status": orderStatus,
    "price": price,
    "model": model?.toJson(),
    "user": user?.toJson(),
    "employee": employee?.toJson(),
    "shipping": shipping?.toJson(),
    "payment_details": paymentDetails?.toJson(),
    "city": city,
  };
}

class AllDetails {
  String? modelId;
  String? orderId;
  String? userId;
  String? addressType;
  String? price;
  String? promocode;
  String? promocodeId;
  String? promoAmount;
  String? name;
  String? mobileNo;
  String? email;
  String? alternateMobNo;
  String? address;
  String? landmark;
  String? state;
  String? pincode;
  String? paymentMethod;
  String? upiId;
  String? accountNo;
  String? ifscCode;
  String? accountHolderName;
  String? bankName;
  DateTime? pickupDate;
  String? pickupTime;

  AllDetails({

    this.addressType,
    this.price,
    this.promocode,
    this.promocodeId,
    this.promoAmount,
    this.name,
    this.mobileNo,
    this.email,
    this.alternateMobNo,
    this.address,
    this.landmark,
    this.state,
    this.pincode,
    this.paymentMethod,
    this.upiId,
    this.accountNo,
    this.ifscCode,
    this.accountHolderName,
    this.bankName,
    this.pickupDate,
    this.pickupTime,
  });

  factory AllDetails.fromJson(Map<String, dynamic> json) => AllDetails(
    addressType: json["address_type"],
    price: json["price"],
    promocode: json["promocode"],
    promocodeId: json["promocode_id"],
    promoAmount: json["promo_amount"],
    name: json["name"],
    mobileNo: json["mobile_no"],
    email: json["email"],
    alternateMobNo: json["alternate_mob_no"],
    address: json["address"],
    landmark: json["landmark"],
    state: json["state"],
    pincode: json["pincode"],
    paymentMethod: json["payment_method"],
    upiId: json["upi_id"],
    accountNo: json["account_no"],
    ifscCode: json["ifsc_code"],
    accountHolderName: json["account_holder_name"],
    bankName: json["bank_name"],
    pickupDate: json["pickup_date"] == null ? null : DateTime.parse(json["pickup_date"]),
    pickupTime: json["pickup_time"],
  );

  Map<String, dynamic> toJson() => {
    "address_type": addressType,
    "price": price,
    "promocode": promocode,
    "promocode_id": promocodeId,
    "promo_amount": promoAmount,
    "name": name,
    "mobile_no": mobileNo,
    "email": email,
    "alternate_mob_no": alternateMobNo,
    "address": address,
    "landmark": landmark,
    "state": state,
    "pincode": pincode,
    "payment_method": paymentMethod,
    "upi_id": upiId,
    "account_no": accountNo,
    "ifsc_code": ifscCode,
    "account_holder_name": accountHolderName,
    "bank_name": bankName,
    "pickup_date": "${pickupDate!.year.toString().padLeft(4, '0')}-${pickupDate!.month.toString().padLeft(2, '0')}-${pickupDate!.day.toString().padLeft(2, '0')}",
    "pickup_time": pickupTime,
  };
}

class Employee {
  dynamic empName;

  Employee({
    this.empName,
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    empName: json["emp_name"],
  );

  Map<String, dynamic> toJson() => {
    "emp_name": empName,
  };
}

class ItemName {
  int? modelId;
  int? basePrice;
  int? finalPrice;
  String? firstAnswer;
  String? skipCalculationReason;
  ProcessedAnswers? processedAnswers;
  List<YesQuestionDetail>? yesQuestionDetails;
  List<dynamic>? noQuestionDetails;
  List<QaDetail>? qaDetails;
  String? capacity;

  ItemName({
    this.modelId,
    this.basePrice,
    this.finalPrice,
    this.firstAnswer,
    this.skipCalculationReason,
    this.processedAnswers,
    this.yesQuestionDetails,
    this.noQuestionDetails,
    this.qaDetails,

    this.capacity,
  });

  factory ItemName.fromJson(Map<String, dynamic> json) => ItemName(
    modelId: json["model_id"],
    basePrice: json["base_price"],
    finalPrice: json["final_price"],
    firstAnswer: json["first_answer"],
    skipCalculationReason: json["skip_calculation_reason"],
    processedAnswers: json["processed_answers"] == null ? null : ProcessedAnswers.fromJson(json["processed_answers"]),
    yesQuestionDetails: json["yes_question_details"] == null ? [] : List<YesQuestionDetail>.from(json["yes_question_details"]!.map((x) => YesQuestionDetail.fromJson(x))),
    noQuestionDetails: json["no_question_details"] == null ? [] : List<dynamic>.from(json["no_question_details"]!.map((x) => x)),
    qaDetails: json["qa_details"] == null ? [] : List<QaDetail>.from(json["qa_details"]!.map((x) => QaDetail.fromJson(x))),

    capacity: json["capacity"],
  );

  Map<String, dynamic> toJson() => {
    "model_id": modelId,
    "base_price": basePrice,
    "final_price": finalPrice,
    "first_answer": firstAnswer,
    "skip_calculation_reason": skipCalculationReason,
    "processed_answers": processedAnswers?.toJson(),
    "yes_question_details": yesQuestionDetails == null ? [] : List<dynamic>.from(yesQuestionDetails!.map((x) => x.toJson())),
    "no_question_details": noQuestionDetails == null ? [] : List<dynamic>.from(noQuestionDetails!.map((x) => x)),
    "qa_details": qaDetails == null ? [] : List<dynamic>.from(qaDetails!.map((x) => x.toJson())),
    "capacity": capacity,
  };
}

class ProcessedAnswers {
  String? the11;
  String? the12;
  String? the13;
  String? the14;

  ProcessedAnswers({
    this.the11,
    this.the12,
    this.the13,
    this.the14,
  });

  factory ProcessedAnswers.fromJson(Map<String, dynamic> json) => ProcessedAnswers(
    the11: json["11"],
    the12: json["12"],
    the13: json["13"],
    the14: json["14"],
  );

  Map<String, dynamic> toJson() => {
    "11": the11,
    "12": the12,
    "13": the13,
    "14": the14,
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

class StepDetails {
  double? additionAmount;
  double? subAmount;

  StepDetails({
    this.additionAmount,
    this.subAmount,
  });

  factory StepDetails.fromJson(Map<String, dynamic> json) => StepDetails(
    additionAmount: json["addition_amount"]?.toDouble(),
    subAmount: json["sub_amount"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "addition_amount": additionAmount,
    "sub_amount": subAmount,
  };
}

class YesQuestionDetail {
  int? questionId;
  String? questionName;
  List<SelectedOption>? selectedOptions;
  List<FieldsProcessed>? fieldsProcessed;

  YesQuestionDetail({
    this.questionId,
    this.questionName,
    this.selectedOptions,
    this.fieldsProcessed,
  });

  factory YesQuestionDetail.fromJson(Map<String, dynamic> json) => YesQuestionDetail(
    questionId: json["question_id"],
    questionName: json["question_name"],
    selectedOptions: json["selected_options"] == null ? [] : List<SelectedOption>.from(json["selected_options"]!.map((x) => SelectedOption.fromJson(x))),
    fieldsProcessed: json["fields_processed"] == null ? [] : List<FieldsProcessed>.from(json["fields_processed"]!.map((x) => FieldsProcessed.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "question_id": questionId,
    "question_name": questionName,
    "selected_options": selectedOptions == null ? [] : List<dynamic>.from(selectedOptions!.map((x) => x.toJson())),
    "fields_processed": fieldsProcessed == null ? [] : List<dynamic>.from(fieldsProcessed!.map((x) => x.toJson())),
  };
}

class FieldsProcessed {
  int? fieldId;
  bool? hasData;
  int? selectedValuesCount;
  List<String>? selectedValues;
  String? fieldName;
  String? warning;

  FieldsProcessed({
    this.fieldId,
    this.hasData,
    this.selectedValuesCount,
    this.selectedValues,
    this.fieldName,
    this.warning,
  });

  factory FieldsProcessed.fromJson(Map<String, dynamic> json) => FieldsProcessed(
    fieldId: json["field_id"],
    hasData: json["has_data"],
    selectedValuesCount: json["selected_values_count"],
    selectedValues: json["selected_values"] == null ? [] : List<String>.from(json["selected_values"]!.map((x) => x)),
    fieldName: json["field_name"],
    warning: json["warning"],
  );

  Map<String, dynamic> toJson() => {
    "field_id": fieldId,
    "has_data": hasData,
    "selected_values_count": selectedValuesCount,
    "selected_values": selectedValues == null ? [] : List<dynamic>.from(selectedValues!.map((x) => x)),
    "field_name": fieldName,
    "warning": warning,
  };
}

class SelectedOption {
  int? fieldId;
  int? optionId;
  String? label;
  int? priceType;
  double? price;
  String? addSub;
  double? calculatedAmount;

  SelectedOption({
    this.fieldId,
    this.optionId,
    this.label,
    this.priceType,
    this.price,
    this.addSub,
    this.calculatedAmount,
  });

  factory SelectedOption.fromJson(Map<String, dynamic> json) => SelectedOption(
    fieldId: json["field_id"],
    optionId: json["option_id"],
    label: json["label"],
    priceType: json["price_type"],
    price: json["price"]?.toDouble(),
    addSub: json["add_sub"],
    calculatedAmount: json["calculated_amount"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "field_id": fieldId,
    "option_id": optionId,
    "label": label,
    "price_type": priceType,
    "price": price,
    "add_sub": addSub,
    "calculated_amount": calculatedAmount,
  };
}

class Model {
  String? title;
  String? modelImg;

  Model({
    this.title,
    this.modelImg,
  });

  factory Model.fromJson(Map<String, dynamic> json) => Model(
    title: json["title"],
    modelImg: json["model_img"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "model_img": modelImg,
  };
}

class PaymentDetails {
  String? paymentMethod;
  dynamic upiId;
  dynamic accountHolderName;
  dynamic ifscCode;
  dynamic accountNumber;
  String? bankName;

  PaymentDetails({
    this.paymentMethod,
    this.upiId,
    this.accountHolderName,
    this.ifscCode,
    this.accountNumber,
    this.bankName,
  });

  factory PaymentDetails.fromJson(Map<String, dynamic> json) => PaymentDetails(
    paymentMethod: json["payment_method"],
    upiId: json["upi_id"],
    accountHolderName: json["account_holder_name"],
    ifscCode: json["ifsc_code"],
    accountNumber: json["account_number"],
    bankName: json["bank_name"],
  );

  Map<String, dynamic> toJson() => {
    "payment_method": paymentMethod,
    "upi_id": upiId,
    "account_holder_name": accountHolderName,
    "ifsc_code": ifscCode,
    "account_number": accountNumber,
    "bank_name": bankName,
  };
}

class Shipping {
  String? shippingAddress1;
  String? pickupDate;
  String? pickupTime;

  Shipping({
    this.shippingAddress1,
    this.pickupDate,
    this.pickupTime,
  });

  factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
    shippingAddress1: json["shipping_address1"],
    pickupDate: json["pickup_date"],
    pickupTime: json["pickup_time"],
  );

  Map<String, dynamic> toJson() => {
    "shipping_address1": shippingAddress1,
    "pickup_date": pickupDate,
    "pickup_time": pickupTime,
  };
}

class Summary {
  int? fieldId;
  String? fieldName;
  List<String>? selectedValues;

  Summary({
    this.fieldId,
    this.fieldName,
    this.selectedValues,
  });

  factory Summary.fromJson(Map<String, dynamic> json) => Summary(
    fieldId: json["field_id"],
    fieldName: json["field_name"],
    selectedValues: json["selected_values"] == null ? [] : List<String>.from(json["selected_values"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "field_id": fieldId,
    "field_name": fieldName,
    "selected_values": selectedValues == null ? [] : List<dynamic>.from(selectedValues!.map((x) => x)),
  };
}

class User {
  String? name;

  User({
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
  };
}
