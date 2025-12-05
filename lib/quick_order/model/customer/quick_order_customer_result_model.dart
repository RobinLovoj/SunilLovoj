import 'dart:convert';

class QuickOrderCustomerResultModel {
  bool? success;
  String? message;
  Customer? customer;

  QuickOrderCustomerResultModel({
    this.success,
    this.message,
    this.customer,
  });

  QuickOrderCustomerResultModel copyWith({
    bool? success,
    String? message,
    Customer? customer,
  }) =>
      QuickOrderCustomerResultModel(
        success: success ?? this.success,
        message: message ?? this.message,
        customer: customer ?? this.customer,
      );

  factory QuickOrderCustomerResultModel.fromRawJson(String str) => QuickOrderCustomerResultModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderCustomerResultModel.fromJson(Map<String, dynamic> json) => QuickOrderCustomerResultModel(
        success: json["success"],
        message: json["message"],
        customer: json["customer"] == null ? null : Customer.fromJson(json["customer"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "customer": customer?.toJson(),
      };
}

class Customer {
  String? storeId;
  String? country;
  String? phoneNumber;
  String? email;
  String? alternatePhoneNumber;
  String? customerName;
  String? gender;
  String? dateOfBirth;
  String? address;
  String? customerFront;
  String? customerBack;
  String? customerSide;
  String? id;

  Customer({
    this.storeId,
    this.country,
    this.phoneNumber,
    this.email,
    this.alternatePhoneNumber,
    this.customerName,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.customerFront,
    this.customerBack,
    this.customerSide,
    this.id,
  });

  Customer copyWith({
    String? storeId,
    String? country,
    String? phoneNumber,
    String? email,
    String? alternatePhoneNumber,
    String? customerName,
    String? gender,
    String? dateOfBirth,
    String? address,
    String? customerFront,
    String? customerBack,
    String? customerSide,
    String? id,
  }) =>
      Customer(
        storeId: storeId ?? this.storeId,
        country: country ?? this.country,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email ?? this.email,
        alternatePhoneNumber: alternatePhoneNumber ?? this.alternatePhoneNumber,
        customerName: customerName ?? this.customerName,
        gender: gender ?? this.gender,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        address: address ?? this.address,
        customerFront: customerFront ?? this.customerFront,
        customerBack: customerBack ?? this.customerBack,
        customerSide: customerSide ?? this.customerSide,
        id: id ?? this.id,
      );

  factory Customer.fromRawJson(String str) => Customer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        storeId: json["storeId"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty
            ? null
            : json["dateOfBirth"].toString().isEmpty
                ? null
                : json["dateOfBirth"],
        address: json["address"],
        customerFront: json["customerFront"],
        customerBack: json["customerBack"],
        customerSide: json["customerSide"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "country": country,
        "phoneNumber": phoneNumber,
        "email": email,
        "alternatePhoneNumber": alternatePhoneNumber,
        "customerName": customerName,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "address": address,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
        "_id": id,
      };
}
