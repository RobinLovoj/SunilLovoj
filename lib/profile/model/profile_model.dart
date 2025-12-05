import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/model/user_fabric_get_model.dart';

class ProfileModel {
  bool? success;
  String? message;
  User? user;
  List<PersonalProfileDatum>? personalProfileData;
  List<BusinessProfileDatum>? businessProfileData;
  List<dynamic>? factoryEmailData;
  List<SignatureData>? signatureImageData;
  ProfileImageData? profileImageData;

  ProfileModel({
    this.success,
    this.message,
    this.user,
    this.personalProfileData,
    this.businessProfileData,
    this.factoryEmailData,
    this.signatureImageData,
    this.profileImageData,
  });

  factory ProfileModel.fromRawJson(String str) => ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        success: json["success"],
        message: json["message"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        personalProfileData: json["personalProfileData"] == null || json["personalProfileData"] == []
            ? []
            : List<PersonalProfileDatum>.from(json["personalProfileData"]!.map((x) => PersonalProfileDatum.fromJson(x))),
        businessProfileData: json["businessProfileData"] == null || json["businessProfileData"] == []
            ? []
            : List<BusinessProfileDatum>.from(json["businessProfileData"]!.map((x) => BusinessProfileDatum.fromJson(x))),
        factoryEmailData: json["factoryEmailData"] == null || json["factoryEmailData"] == [] ? [] : List<dynamic>.from(json["factoryEmailData"]!.map((x) => x)),
        signatureImageData: json["signatureImageData"] == null || json["signatureImageData"] == []
            ? []
            : List<SignatureData>.from(json["signatureImageData"]!.map((x) => SignatureData.fromJson(x))),
        profileImageData:
            json["profileImageData"] == null || json["profileImageData"] is List || json["profileImageData"] == [] ? null : ProfileImageData.fromJson(json["profileImageData"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "user": user?.toJson(),
        "personalProfileData": personalProfileData == null ? [] : List<dynamic>.from(personalProfileData!.map((x) => x.toJson())),
        "businessProfileData": businessProfileData == null ? [] : List<dynamic>.from(businessProfileData!.map((x) => x.toJson())),
        "factoryEmailData": factoryEmailData == null ? [] : List<dynamic>.from(factoryEmailData!.map((x) => x)),
        "signatureImageData": signatureImageData == null ? [] : List<dynamic>.from(signatureImageData!.map((x) => x)),
        "profileImageData": profileImageData?.toJson(),
      };
}

class BusinessProfileDatum {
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

  BusinessProfileDatum({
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
  });

  factory BusinessProfileDatum.fromRawJson(String str) => BusinessProfileDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BusinessProfileDatum.fromJson(Map<String, dynamic> json) => BusinessProfileDatum(
        businessName: json["businessName"],
        businessEmail: json["businessEmail"],
        mobNumber: json["mobNumber"].toString(),
        businessAddress1: json["businessAddress1"],
        businessAddress2: json["businessAddress2"],
        city: json["city"],
        cityPinCode: json["cityPinCode"].toString(),
        country: json["country"],
        state: json["state"],
        registrationNumber: json["RegistrationNumber"],
        gstNumber: json["GstNumber"],
        panNumber: json["PanNumber"],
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
      );

  Map<String, dynamic> toJson() => {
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
      };
}

class PersonalProfileDatum {
  String? id;
  String? user;
  String? name;
  String? email;
  String? phoneNumber;
  String? ownerAddress1;
  String? ownerAddress2;
  String? ownerCityName;
  String? ownerAreaPinCode;
  String? uploadAdharCardFront;
  String? uploadAdharCardBack;
  String? uploadDrivingLicense;
  String? uploadPassport;
  String? uploadPanCard;
  String? nominee;
  String? nomineePhoneNumber;
  String? nomineeAdharNumber;
  String? storeType;
  int? v;
  String? uploadBankPassbook;
  String? uploadElectricWaterBill;
  List<String>? uploadOtherDetails;
  String? uploadVoterPassportId;
  String? country;
  String? state;

  PersonalProfileDatum({
    this.id,
    this.user,
    this.name,
    this.email,
    this.phoneNumber,
    this.ownerAddress1,
    this.ownerAddress2,
    this.ownerCityName,
    this.ownerAreaPinCode,
    this.uploadAdharCardFront,
    this.uploadAdharCardBack,
    this.uploadDrivingLicense,
    this.uploadPassport,
    this.uploadPanCard,
    this.nominee,
    this.nomineePhoneNumber,
    this.nomineeAdharNumber,
    this.v,
    this.uploadBankPassbook,
    this.uploadElectricWaterBill,
    this.uploadOtherDetails,
    this.uploadVoterPassportId,
    this.country,
    this.state,
    this.storeType,
  });

  factory PersonalProfileDatum.fromRawJson(String str) => PersonalProfileDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonalProfileDatum.fromJson(Map<String, dynamic> json) => PersonalProfileDatum(
        id: json["_id"],
        user: json["user"],
        name: json["name"],
        email: json["email"],
        storeType: json['storeType'],
        phoneNumber: json["phoneNumber"].toString(),
        ownerAddress1: json["ownerAddress1"],
        ownerAddress2: json["ownerAddress2"],
        ownerCityName: json["ownerCityName"],
        ownerAreaPinCode: json["ownerAreaPinCode"].toString(),
        uploadAdharCardFront: json["uploadAdharCardFront"].toString(),
        uploadAdharCardBack: json["uploadAdharCardBack"].toString(),
        uploadDrivingLicense: json["uploadDrivingLicense"].toString(),
        uploadPassport: json["uploadPassport"],
        uploadPanCard: json["uploadPanCard"].toString(),
        nominee: json["Nominee"],
        nomineePhoneNumber: json["NomineePhoneNumber"].toString(),
        nomineeAdharNumber: json["NomineeAdharNumber"].toString(),
        v: json["__v"],
        uploadBankPassbook: json["uploadBankPassbook"].toString(),
        uploadElectricWaterBill: json["uploadElectricWaterBill"].toString(),
        uploadOtherDetails: json["uploadOtherDetails"] == null || json["uploadOtherDetails"] == [] ? [] : List<String>.from(json["uploadOtherDetails"]!.map((x) => x)),
        uploadVoterPassportId: json["uploadVoterPassportId"].toString(),
        country: json["country"],
        state: json["state"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user": user,
        "name": name,
        "email": email,
        "phoneNumber": phoneNumber,
        "ownerAddress1": ownerAddress1,
        "ownerAddress2": ownerAddress2,
        "ownerCityName": ownerCityName,
        "ownerAreaPinCode": ownerAreaPinCode,
        "uploadAdharCardFront": uploadAdharCardFront,
        "uploadAdharCardBack": uploadAdharCardBack,
        "uploadDrivingLicense": uploadDrivingLicense,
        "uploadPassport": uploadPassport,
        "uploadPanCard": uploadPanCard,
        "Nominee": nominee,
        "NomineePhoneNumber": nomineePhoneNumber,
        "NomineeAdharNumber": nomineeAdharNumber,
        "__v": v,
        "uploadBankPassbook": uploadBankPassbook,
        "uploadElectricWaterBill": uploadElectricWaterBill,
        "uploadOtherDetails": uploadOtherDetails == null ? [] : List<dynamic>.from(uploadOtherDetails!.map((x) => x)),
        "uploadVoterPassportId": uploadVoterPassportId,
        "country": country,
        "state": state,
        "storeType": storeType,
      };
}

class ProfileImageData {
  String? id;
  String? user;
  String? imageUrl;
  int? v;

  ProfileImageData({
    this.id,
    this.user,
    this.imageUrl,
    this.v,
  });

  factory ProfileImageData.fromRawJson(String str) => ProfileImageData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileImageData.fromJson(Map<String, dynamic> json) => ProfileImageData(
        id: json["_id"],
        user: json["user"],
        imageUrl: json["imageUrl"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user": user,
        "imageUrl": imageUrl,
        "__v": v,
      };
}

class User {
  String? id;
  String? storeId;
  String? storeNumber;
  String? email;
  String? name;

  User({
    this.id,
    this.storeId,
    this.storeNumber,
    this.email,
    this.name,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["_id"],
        storeId: json["storeId"],
        storeNumber: json["storeNumber"],
        email: json["email"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "storeNumber": storeNumber,
        "email": email,
        "name": name,
      };
}

ValueNotifier<PersonalProfileDatum> profileOnboardingForm = ValueNotifier<PersonalProfileDatum>(
  (PersonalProfileDatum()),
);
ValueNotifier<String?> shopName = ValueNotifier<String?>(null);

ValueNotifier<BusinessProfileDatum> businessProfileOnboardingForm = ValueNotifier<BusinessProfileDatum>(
  (BusinessProfileDatum()),
);

ValueNotifier<List<Fabric>> userFabric = ValueNotifier<List<Fabric>>(
  ([]),
);

class SignatureData {
  String? id;
  String? user;
  String? signatureFile1;
  dynamic signatureFile2;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SignatureData({
    this.id,
    this.user,
    this.signatureFile1,
    this.signatureFile2,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SignatureData.fromRawJson(String str) => SignatureData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SignatureData.fromJson(Map<String, dynamic> json) => SignatureData(
        id: json["_id"],
        user: json["user"],
        signatureFile1: json["signatureFile1"],
        signatureFile2: json["signatureFile2"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user": user,
        "signatureFile1": signatureFile1,
        "signatureFile2": signatureFile2,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
