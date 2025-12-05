import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  final bool? success;
  final String? message;
  final String? token;
  final Worker? worker;
  final User? user;
  final int? id;
  final String? deviceToken;
  final String? lat;
  final String? long; 

  LoginModel({
    this.success,
    this.message,
    this.token,
    this.id = 1,
    this.worker,
    this.user,
    this.deviceToken,
    this.lat, 
    this.long
  });

  LoginModel copyWith({
    bool? success,
    String? message,
    String? token,
    Worker? worker,
    User? user,
    int? id,
    String? deviceToken,
    String? lat,
    String? long,
  }) =>
      LoginModel(
        success: success ?? this.success,
        message: message ?? this.message,
        token: token ?? this.token,
        worker: worker ?? this.worker,
        user: user ?? this.user,
        id: id,
        deviceToken: deviceToken ?? this.deviceToken,
        lat: lat ?? this.lat,
        long: long ?? this.long,
      );

  factory LoginModel.fromJson(Map<dynamic, dynamic> json) => LoginModel(
        success: json["success"],
        message: json["message"],
        token: json["token"],
        worker: json["worker"] == null ? null : Worker.fromJson(json["worker"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        deviceToken: json["deviceToken"],
        lat: json["lat"],
        long: json["long"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "token": token,
        "ide": id,
        "worker": worker?.toJson(),
        "user": user?.toJson(),
        "deviceToken": deviceToken,
         "lat": lat,
         "long": long, 
      };
}

class User {
  bool websitePermission;
  bool productStatus;
  bool measurmentStatus;
  bool fabricStatus;
  String? profile_image_url;
  String? id;
  String? storeId;
  String? storeNumber;
  String? email;
  String? mobileNumber;
  String? name;
  String? storeType;
  String? role;
  List<dynamic>? associate;
  List<dynamic>? associated;
  bool personalProfileStatus;
  bool businessProfileStatus;
  bool profilePhotoStatus;
  bool profileSignatureStatus;
  bool profileFactoryStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? deviceToken;
  bool? activestatus;
  bool superAdminPermission;
  String? otp;
  List<String> makingProductList;
  List<String> specialist;
  DateTime? otpSentAt;
  String? typeOfStylist;
  String? countryCode;

  User({
    this.websitePermission = false,
    this.productStatus = false,
    this.measurmentStatus = false,
    this.fabricStatus = false,
    this.id,
    this.storeId,
    this.profile_image_url,
    this.storeNumber,
    this.email,
    this.mobileNumber,
    this.name,
    this.storeType,
    this.role,
    this.associate,
    this.associated,
    this.personalProfileStatus = false,
    this.businessProfileStatus = false,
    this.profilePhotoStatus = false,
    this.profileSignatureStatus = false,
    this.profileFactoryStatus = false,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.deviceToken,
    this.activestatus,
    this.superAdminPermission = false,
    this.otp,
    this.otpSentAt,
    this.makingProductList = const [],
    this.specialist = const [],
    this.typeOfStylist,
    this.countryCode,
  });

  User copyWith({
    bool? websitePermission,
    bool? productStatus,
    bool? measurmentStatus,
    bool? fabricStatus,
    String? profile_image_url,
    String? id,
    String? storeId,
    String? storeNumber,
    String? email,
    String? mobileNumber,
    String? name,
    String? storeType,
    String? role,
    List<dynamic>? associate,
    List<dynamic>? associated,
    bool? personalProfileStatus,
    bool? businessProfileStatus,
    bool? profilePhotoStatus,
    bool? profileSignatureStatus,
    bool? profileFactoryStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
    String? deviceToken,
    bool? activestatus,
    bool? superAdminPermission,
    String? otp,
    List<String>? makingProductList,
    List<String>? specialist,
    DateTime? otpSentAt,
    String? typeOfStylist,
    String? countryCode,
  }) {
    return User(
      websitePermission: websitePermission ?? this.websitePermission,
      productStatus: productStatus ?? this.productStatus,
      measurmentStatus: measurmentStatus ?? this.measurmentStatus,
      fabricStatus: fabricStatus ?? this.fabricStatus,
      profile_image_url: profile_image_url ?? this.profile_image_url,
      id: id ?? this.id,
      storeId: storeId ?? this.storeId,
      storeNumber: storeNumber ?? this.storeNumber,
      email: email ?? this.email,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      name: name ?? this.name,
      storeType: storeType ?? this.storeType,
      role: role ?? this.role,
      associate: associate ?? this.associate,
      associated: associated ?? this.associated,
      personalProfileStatus: personalProfileStatus ?? this.personalProfileStatus,
      businessProfileStatus: businessProfileStatus ?? this.businessProfileStatus,
      profilePhotoStatus: profilePhotoStatus ?? this.profilePhotoStatus,
      profileSignatureStatus: profileSignatureStatus ?? this.profileSignatureStatus,
      profileFactoryStatus: profileFactoryStatus ?? this.profileFactoryStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
      deviceToken: deviceToken ?? this.deviceToken,
      activestatus: activestatus ?? this.activestatus,
      superAdminPermission: superAdminPermission ?? this.superAdminPermission,
      otp: otp ?? this.otp,
      makingProductList: makingProductList ?? this.makingProductList,
      specialist: specialist ?? this.specialist,
      otpSentAt: otpSentAt ?? this.otpSentAt,
      typeOfStylist: typeOfStylist ?? this.typeOfStylist,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
        websitePermission: json["websitePermission"] == null ? false : json["websitePermission"],
        productStatus: json["productStatus"] == null ? false : json["productStatus"],
        measurmentStatus: json["measurmentStatus"] == null ? false : json["measurmentStatus"],
        makingProductList:
            json["makingProductList"] == null ? [] : List<String>.from(json["makingProductList"]!.map((x) => x)),
        specialist: json["specialist"] == null ? [] : List<String>.from(json["specialist"]!.map((x) => x)),
        fabricStatus: json["fabricStatus"] == null ? false : json["fabricStatus"],
        id: json["_id"],
        profile_image_url: json['profile_image_url'],
        storeId: json["storeId"],
        storeNumber: json["storeNumber"],
        email: json["email"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        storeType: json["storeType"],
        role: json["role"],
        associate: json["Associate"] == null ? [] : List<dynamic>.from(json["Associate"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<dynamic>.from(json["Associated"]!.map((x) => x)),
        personalProfileStatus: json["personalProfileStatus"] == null ? false : json["personalProfileStatus"],
        businessProfileStatus: json["businessProfileStatus"] == null ? false : json["businessProfileStatus"],
        profilePhotoStatus: json["profilePhotoStatus"] == null ? false : json["profilePhotoStatus"],
        profileSignatureStatus: json["profileSignatureStatus"] == null ? false : json["profileSignatureStatus"],
        profileFactoryStatus: json["profileFactoryStatus"] == null ? false : json["profileFactoryStatus"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        deviceToken: json["deviceToken"],
        activestatus: json["activestatus"] == null ? false : json["activestatus"],
        superAdminPermission: json["superAdminPermission"] == null ? false : json["superAdminPermission"],
        otp: json["otp"],
        otpSentAt: json["otpSentAt"] == null ? null : DateTime.parse(json["otpSentAt"]),
        typeOfStylist: json["typeOfStylist"],
        countryCode: json["countryCode"],
      );

  Map<String, dynamic> toJson() => {
        "websitePermission": websitePermission,
        "productStatus": productStatus,
        "measurmentStatus": measurmentStatus,
        'makingProductList': makingProductList,
        'specialist': specialist,
        "fabricStatus": fabricStatus,
        "profile_image_url": profile_image_url,
        "_id": id,
        "storeId": storeId,
        "storeNumber": storeNumber,
        "email": email,
        "mobileNumber": mobileNumber,
        "name": name,
        "storeType": storeType,
        "role": role,
        "Associate": associate == null ? [] : List<dynamic>.from(associate!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "personalProfileStatus": personalProfileStatus,
        "businessProfileStatus": businessProfileStatus,
        "profilePhotoStatus": profilePhotoStatus,
        "profileSignatureStatus": profileSignatureStatus,
        "profileFactoryStatus": profileFactoryStatus,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "deviceToken": deviceToken,
        "activestatus": activestatus,
        "superAdminPermission": superAdminPermission,
        "otp": otp,
        "otpSentAt": otpSentAt?.toIso8601String(),
        "typeOfStylist": typeOfStylist,
        "countryCode": countryCode,
      };
}

class Worker {
  String? id;
  String? storeId;
  String? storeNumber;
  String? storeType;
  String? name;
  String? email;
  dynamic workerProfileImage;
  String? role;
  bool? activestatus;
  DateTime? joiningDate;
  int? salary;
  String? address;
  dynamic aadharCardFront;
  dynamic aadharCardBack;
  dynamic panCardFront;
  dynamic employmentDocumentPdf1;
  dynamic employmentDocumentPdf2;
  dynamic otherDocument1;
  dynamic otherDocument2;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Worker({
    this.id,
    this.storeId,
    this.storeNumber,
    this.storeType,
    this.name,
    this.email,
    this.workerProfileImage,
    this.role,
    this.activestatus,
    this.joiningDate,
    this.salary,
    this.address,
    this.aadharCardFront,
    this.aadharCardBack,
    this.panCardFront,
    this.employmentDocumentPdf1,
    this.employmentDocumentPdf2,
    this.otherDocument1,
    this.otherDocument2,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Worker copyWith({
    String? id,
    String? storeId,
    String? storeNumber,
    String? storeType,
    String? name,
    String? email,
    dynamic workerProfileImage,
    String? role,
    bool? activestatus,
    DateTime? joiningDate,
    int? salary,
    String? address,
    dynamic aadharCardFront,
    dynamic aadharCardBack,
    dynamic panCardFront,
    dynamic employmentDocumentPdf1,
    dynamic employmentDocumentPdf2,
    dynamic otherDocument1,
    dynamic otherDocument2,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) {
    return Worker(
      id: id ?? this.id,
      storeId: storeId ?? this.storeId,
      storeNumber: storeNumber ?? this.storeNumber,
      storeType: storeType ?? this.storeType,
      name: name ?? this.name,
      email: email ?? this.email,
      workerProfileImage: workerProfileImage ?? this.workerProfileImage,
      role: role ?? this.role,
      activestatus: activestatus ?? this.activestatus,
      joiningDate: joiningDate ?? this.joiningDate,
      salary: salary ?? this.salary,
      address: address ?? this.address,
      aadharCardFront: aadharCardFront ?? this.aadharCardFront,
      aadharCardBack: aadharCardBack ?? this.aadharCardBack,
      panCardFront: panCardFront ?? this.panCardFront,
      employmentDocumentPdf1: employmentDocumentPdf1 ?? this.employmentDocumentPdf1,
      employmentDocumentPdf2: employmentDocumentPdf2 ?? this.employmentDocumentPdf2,
      otherDocument1: otherDocument1 ?? this.otherDocument1,
      otherDocument2: otherDocument2 ?? this.otherDocument2,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
    );
  }

  factory Worker.fromRawJson(String str) => Worker.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Worker.fromJson(Map<String, dynamic> json) => Worker(
        id: json["_id"],
        storeId: json["storeId"],
        storeNumber: json["storeNumber"],
        storeType: json["storeType"],
        name: json["name"],
        email: json["email"],
        workerProfileImage: json["workerProfileImage"],
        role: json["role"],
        activestatus: json["activestatus"],
        joiningDate: json["joiningDate"] == null ? null : DateTime.parse(json["joiningDate"]),
        salary: json["salary"],
        address: json["address"],
        aadharCardFront: json["aadharCardFront"],
        aadharCardBack: json["aadharCardBack"],
        panCardFront: json["panCardFront"],
        employmentDocumentPdf1: json["employmentDocumentPdf1"],
        employmentDocumentPdf2: json["employmentDocumentPdf2"],
        otherDocument1: json["otherDocument1"],
        otherDocument2: json["otherDocument2"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "storeNumber": storeNumber,
        "storeType": storeType,
        "name": name,
        "email": email,
        "workerProfileImage": workerProfileImage,
        "role": role,
        "activestatus": activestatus,
        "joiningDate": joiningDate?.toIso8601String(),
        "salary": salary,
        "address": address,
        "aadharCardFront": aadharCardFront,
        "aadharCardBack": aadharCardBack,
        "panCardFront": panCardFront,
        "employmentDocumentPdf1": employmentDocumentPdf1,
        "employmentDocumentPdf2": employmentDocumentPdf2,
        "otherDocument1": otherDocument1,
        "otherDocument2": otherDocument2,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
