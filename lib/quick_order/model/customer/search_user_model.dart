import 'dart:convert';

class QucikOrderSearchUserModel {
  bool? success;
  String? message;
  List<Customer>? customer;

  QucikOrderSearchUserModel({
    this.success,
    this.message,
    this.customer,
  });

  factory QucikOrderSearchUserModel.fromRawJson(String str) => QucikOrderSearchUserModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QucikOrderSearchUserModel.fromJson(Map<String, dynamic> json) => QucikOrderSearchUserModel(
        success: json["success"],
        message: json["message"],
        customer: json["customer"] == null ? [] : List<Customer>.from(json["customer"]!.map((x) => Customer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "customer": customer == null ? [] : List<dynamic>.from(customer!.map((x) => x.toJson())),
      };
}

class Customer {
  String? id;
  String? storeId;
  String? orderNumber;
  String? customerName;
  String? gender;
  String? dateOfBirth;
  String? country;
  String? phoneNumber;
  String? alternatePhoneNumber;
  String? email;
  String? address;
  String? customerFront;
  String? customerBack;
  String? customerSide;
  int? v;

  Customer({
    this.id,
    this.storeId,
    this.orderNumber,
    this.customerName,
    this.gender,
    this.dateOfBirth,
    this.country,
    this.phoneNumber,
    this.alternatePhoneNumber,
    this.email,
    this.address,
    this.customerFront,
    this.customerBack,
    this.customerSide,
    this.v,
  });

  factory Customer.fromRawJson(String str) => Customer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["_id"],
        storeId: json["storeId"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty
            ? null
            : json["dateOfBirth"].toString().isEmpty
                ? null
                : json["dateOfBirth"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        customerFront: json["customerFront"],
        customerBack: json["customerBack"],
        customerSide: json["customerSide"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "orderNumber": orderNumber,
        "customerName": customerName,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "country": country,
        "phoneNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "address": address,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
        "__v": v,
      };
}
