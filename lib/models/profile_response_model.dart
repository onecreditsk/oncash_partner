
import 'dart:convert';

ProfileResponseModel profileResponseModelFromJson(String str) => ProfileResponseModel.fromJson(json.decode(str));

String profileResponseModelToJson(ProfileResponseModel data) => json.encode(data.toJson());

class ProfileResponseModel {
  bool? success;
  double? rating;
  Data? data;

  ProfileResponseModel({
    this.success,
    this.rating,
    this.data,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) => ProfileResponseModel(
    success: json["success"],
    rating: json['rating'],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "rating": rating,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  int? primaryVendorId;
  String? categoryId;
  String? name;
  dynamic email;
  String? shopName;
  String? shopAddress;
  String? pincode;
  String? gstOrMsme;
  String? gstOrMsmeNo;
  String? panNo;
  String? aadharNo;
  String? phoneNo;
  String? altPh;
  String? panImage;
  dynamic aadharImage;
  String? vendorPhoto;
  String? shopPhoto;
  String? mpin;
  int? biometric;
  String? authToken;
  String? firebaseToken;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? businessHrs;
  String? services;

  Data({
    this.id,
    this.primaryVendorId,
    this.categoryId,
    this.name,
    this.email,
    this.shopName,
    this.shopAddress,
    this.pincode,
    this.gstOrMsme,
    this.gstOrMsmeNo,
    this.panNo,
    this.aadharNo,
    this.phoneNo,
    this.altPh,
    this.panImage,
    this.aadharImage,
    this.vendorPhoto,
    this.shopPhoto,
    this.mpin,
    this.biometric,
    this.authToken,
    this.firebaseToken,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.businessHrs,
    this.services,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    primaryVendorId: json["primary_vendor_id"],
    categoryId: json["category_id"],
    name: json["name"],
    email: json["email"],
    shopName: json["shop_name"],
    shopAddress: json["shop_address"],
    pincode: json["pincode"],
    gstOrMsme: json["gst_or_msme"],
    gstOrMsmeNo: json["gst_or_msme_no"],
    panNo: json["pan_no"],
    aadharNo: json["aadhar_no"],
    phoneNo: json["phone_no"],
    altPh: json["alt_ph"],
    panImage: json["pan_image"],
    aadharImage: json["aadhar_image"],
    vendorPhoto: json["vendor_photo"],
    shopPhoto: json["shop_photo"],
    mpin: json["mpin"],
    biometric: json["biometric"],
    authToken: json["auth_token"],
    firebaseToken: json["firebase_token"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    businessHrs: json["business_hrs"],
    services: json["services"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "primary_vendor_id": primaryVendorId,
    "category_id": categoryId,
    "name": name,
    "email": email,
    "shop_name": shopName,
    "shop_address": shopAddress,
    "pincode": pincode,
    "gst_or_msme": gstOrMsme,
    "gst_or_msme_no": gstOrMsmeNo,
    "pan_no": panNo,
    "aadhar_no": aadharNo,
    "phone_no": phoneNo,
    "alt_ph": altPh,
    "pan_image": panImage,
    "aadhar_image": aadharImage,
    "vendor_photo": vendorPhoto,
    "shop_photo": shopPhoto,
    "mpin": mpin,
    "biometric": biometric,
    "auth_token": authToken,
    "firebase_token": firebaseToken,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "business_hrs": businessHrs,
    "services": services,
  };
}
