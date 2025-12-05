import 'dart:convert';

class Workers {
  String? id;
  String? storeId;
  String? storeNumber;
  String? storeType;
  String? name;
  String? email;
  String? password;
  String? workerProfileImage;
  String? role;
  String? location;
  bool? activestatus;
  String? joiningDate;
  String? salary;
  String? address;
  String? aadharCardFront;
  String? aadharCardBack;
  String? panCardFront;
  String? employmentDocumentPdf1;
  String? employmentDocumentPdf2;
  String? otherDocument1;
  String? otherDocument2;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Workers({
    this.id,
    this.storeId,
    this.storeNumber,
    this.storeType,
    this.name,
    this.email,
    this.password,
    this.workerProfileImage,
    this.role,
    this.location,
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

  factory Workers.fromRawJson(String str) => Workers.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Workers.fromJson(Map<String, dynamic> json) => Workers(
        id: json["_id"],
        storeId: json["storeId"],
        storeNumber: json["storeNumber"],
        storeType: json["storeType"],
        name: json["name"],
        email: json["email"],
        password: json["password"],
        workerProfileImage: json["workerProfileImage"],
        role: json["role"],
        location: json['location'],
        activestatus: json["activestatus"],
        joiningDate: json["joiningDate"] == null ? null : json["joiningDate"].toString(),
        salary: json["salary"] == null ? null : json["salary"].toString(),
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
        "password": password,
        "workerProfileImage": workerProfileImage,
        "role": role,
        "location": location,
        "activestatus": activestatus,
        "joiningDate": joiningDate.toString(),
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
