import 'dart:convert';

class BusinessProfileModel {
  bool? success;
  String? message;
  Data? data;

  BusinessProfileModel({
    this.success,
    this.message,
    this.data,
  });

  factory BusinessProfileModel.fromRawJson(String str) => BusinessProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BusinessProfileModel.fromJson(Map<String, dynamic> json) => BusinessProfileModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? user;
  String? businessName;
  String? businessEmail;
  String? mobNumber;
  String? businessAddress1;
  String? businessAddress2;
  String? city;
  String? cityPinCode;
  String? country;
  String? state;
  String? registrationNumber;
  String? gstNumber;
  String? panNumber;
  String? businessPancard;
  String? businessBankStatementPdf;
  String? businessBankStatementPicture;
  String? businessSalePurchaseFile;
  String? uploadSelfieWithShop;
  String? businessProfileImage;
  String? businessInformationCetificate;
  String? businessGstCertificate;
  String? businessElectricWater;
  String? businessVisitingCard;
  String? businessSaleBillRecord;
  String? businessShopPicture;
  List<String>? businessOtherDocment;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.user,
    this.businessName,
    this.businessEmail,
    this.mobNumber,
    this.businessAddress1,
    this.businessAddress2,
    this.city,
    this.cityPinCode,
    this.country,
    this.state,
    this.registrationNumber,
    this.gstNumber,
    this.panNumber,
    this.businessPancard,
    this.businessBankStatementPdf,
    this.businessBankStatementPicture,
    this.businessSalePurchaseFile,
    this.uploadSelfieWithShop,
    this.businessProfileImage,
    this.businessInformationCetificate,
    this.businessGstCertificate,
    this.businessElectricWater,
    this.businessVisitingCard,
    this.businessSaleBillRecord,
    this.businessShopPicture,
    this.businessOtherDocment,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        user: json["user"],
        businessName: json["businessName"],
        businessEmail: json["businessEmail"],
        mobNumber: json["mobNumber"].toString(),
        businessAddress1: json["businessAddress1"],
        businessAddress2: json["businessAddress2"],
        city: json["city"],
        cityPinCode: json["cityPinCode"].toString(),
        country: json["country"],
        state: json["state"],
        registrationNumber: json["RegistrationNumber"].toString(),
        gstNumber: json["GstNumber"].toString(),
        panNumber: json["PanNumber"].toString(),
        businessPancard: json["businessPancard"],
        businessBankStatementPdf: json["businessBankStatementPDF"],
        businessBankStatementPicture: json["businessBankStatementPicture"],
        businessSalePurchaseFile: json["businessSalePurchaseFile"],
        uploadSelfieWithShop: json["uploadSelfieWithShop"],
        businessProfileImage: json["businessProfileImage"],
        businessInformationCetificate: json["businessInformationCetificate"],
        businessGstCertificate: json["businessGstCertificate"],
        businessElectricWater: json["businessElectricWater"],
        businessVisitingCard: json["businessVisitingCard"],
        businessSaleBillRecord: json["businessSaleBillRecord"],
        businessShopPicture: json["businessShopPicture"],
        businessOtherDocment: json["businessOtherDocment"] == null ? [] : List<String>.from(json["businessOtherDocment"]!.map((x) => x)),
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "user": user,
        "businessName": businessName,
        "businessEmail": businessEmail,
        "mobNumber": mobNumber,
        "businessAddress1": businessAddress1,
        "businessAddress2": businessAddress2,
        "city": city,
        "cityPinCode": cityPinCode,
        "country": country,
        "state": state,
        "RegistrationNumber": registrationNumber,
        "GstNumber": gstNumber,
        "PanNumber": panNumber,
        "businessPancard": businessPancard,
        "businessBankStatementPDF": businessBankStatementPdf,
        "businessBankStatementPicture": businessBankStatementPicture,
        "businessSalePurchaseFile": businessSalePurchaseFile,
        "uploadSelfieWithShop": uploadSelfieWithShop,
        "businessProfileImage": businessProfileImage,
        "businessInformationCetificate": businessInformationCetificate,
        "businessGstCertificate": businessGstCertificate,
        "businessElectricWater": businessElectricWater,
        "businessVisitingCard": businessVisitingCard,
        "businessSaleBillRecord": businessSaleBillRecord,
        "businessShopPicture": businessShopPicture,
        "businessOtherDocment": businessOtherDocment == null ? [] : List<dynamic>.from(businessOtherDocment!.map((x) => x)),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
