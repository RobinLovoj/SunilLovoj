import 'dart:convert';

class PaymentMethodListModel {
  bool? success;
  String? message;
  Data? data;

  PaymentMethodListModel({
    this.success,
    this.message,
    this.data,
  });

  factory PaymentMethodListModel.fromRawJson(String str) =>
      PaymentMethodListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentMethodListModel.fromJson(Map<String, dynamic> json) =>
      PaymentMethodListModel(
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
  PaymentMethods? paymentMethods;
  String? id;
  String? storeId;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.paymentMethods,
    this.id,
    this.storeId,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        paymentMethods: json["paymentMethods"] == null
            ? null
            : PaymentMethods.fromJson(json["paymentMethods"]),
        id: json["_id"],
        storeId: json["storeId"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "paymentMethods": paymentMethods?.toJson(),
        "_id": id,
        "storeId": storeId,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class PaymentMethods {
  List<Paypal>? paypal;
  List<Iban>? iban;
  List<Account>? account;
  List<Upi>? upi;
  List<QrCode>? qrCode;

  PaymentMethods({
    this.paypal,
    this.iban,
    this.account,
    this.upi,
    this.qrCode,
  });

  factory PaymentMethods.fromRawJson(String str) =>
      PaymentMethods.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentMethods.fromJson(Map<String, dynamic> json) => PaymentMethods(
        paypal: json["paypal"] == null
            ? []
            : List<Paypal>.from(json["paypal"]!.map((x) => Paypal.fromJson(x))),
        iban: json["iban"] == null
            ? []
            : List<Iban>.from(json["iban"]!.map((x) => Iban.fromJson(x))),
        account: json["account"] == null
            ? []
            : List<Account>.from(
                json["account"]!.map((x) => Account.fromJson(x))),
        upi: json["upi"] == null
            ? []
            : List<Upi>.from(json["upi"]!.map((x) => Upi.fromJson(x))),
        qrCode: json["qrCode"] == null
            ? []
            : List<QrCode>.from(json["qrCode"]!.map((x) => QrCode.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "paypal": paypal == null
            ? []
            : List<dynamic>.from(paypal!.map((x) => x.toJson())),
        "iban": iban == null
            ? []
            : List<dynamic>.from(iban!.map((x) => x.toJson())),
        "account": account == null
            ? []
            : List<dynamic>.from(account!.map((x) => x.toJson())),
        "upi":
            upi == null ? [] : List<dynamic>.from(upi!.map((x) => x.toJson())),
        "qrCode": qrCode == null
            ? []
            : List<dynamic>.from(qrCode!.map((x) => x.toJson())),
      };
}

class Account {
  String? accNumber;
  String? bankName;
  String? ifscCode;
  String? accHolderName;
  String? id;

  Account({
    this.accNumber,
    this.bankName,
    this.ifscCode,
    this.accHolderName,
    this.id,
  });

  factory Account.fromRawJson(String str) => Account.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        accNumber: json["accNumber"],
        bankName: json["bankName"],
        ifscCode: json["ifscCode"],
        accHolderName: json["accHolderName"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "accNumber": accNumber,
        "bankName": bankName,
        "ifscCode": ifscCode,
        "accHolderName": accHolderName,
        "_id": id,
      };
}

class Iban {
  String? ibanNumber;
  String? id;

  Iban({
    this.ibanNumber,
    this.id,
  });

  factory Iban.fromRawJson(String str) => Iban.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Iban.fromJson(Map<String, dynamic> json) => Iban(
        ibanNumber: json["ibanNumber"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "ibanNumber": ibanNumber,
        "_id": id,
      };
}

class Paypal {
  String? paypalNumber;
  String? id;

  Paypal({
    this.paypalNumber,
    this.id,
  });

  factory Paypal.fromRawJson(String str) => Paypal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Paypal.fromJson(Map<String, dynamic> json) => Paypal(
        paypalNumber: json["paypalNumber"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "paypalNumber": paypalNumber,
        "_id": id,
      };
}

class QrCode {
  String? qrCodeImage;
  String? id;

  QrCode({
    this.qrCodeImage,
    this.id,
  });

  factory QrCode.fromRawJson(String str) => QrCode.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QrCode.fromJson(Map<String, dynamic> json) => QrCode(
        qrCodeImage: json["qrCodeImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "qrCodeImage": qrCodeImage,
        "_id": id,
      };
}

class Upi {
  String? upiNumber;
  String? id;

  Upi({
    this.upiNumber,
    this.id,
  });

  factory Upi.fromRawJson(String str) => Upi.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Upi.fromJson(Map<String, dynamic> json) => Upi(
        upiNumber: json["upiNumber"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "upiNumber": upiNumber,
        "_id": id,
      };
}
