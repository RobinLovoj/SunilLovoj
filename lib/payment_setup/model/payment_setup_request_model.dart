import 'dart:convert';

class PaymentSetupRequestModel {
  List<Paypal>? paypal;
  List<Iban>? iban;
  List<Account>? account;
  List<Upi>? upi;
  List<QrCode>? qrCode;

  PaymentSetupRequestModel({
    this.paypal,
    this.iban,
    this.account,
    this.upi,
    this.qrCode,
  });

  factory PaymentSetupRequestModel.fromRawJson(String str) =>
      PaymentSetupRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentSetupRequestModel.fromJson(Map<String, dynamic> json) =>
      PaymentSetupRequestModel(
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

  Account({
    this.accNumber,
    this.bankName,
    this.ifscCode,
    this.accHolderName,
  });

  factory Account.fromRawJson(String str) => Account.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        accNumber: json["accNumber"],
        bankName: json["bankName"],
        ifscCode: json["ifscCode"],
        accHolderName: json["accHolderName"],
      );

  Map<String, dynamic> toJson() => {
        "accNumber": accNumber,
        "bankName": bankName,
        "ifscCode": ifscCode,
        "accHolderName": accHolderName,
      };
}

class Iban {
  String? ibanNumber;

  Iban({
    this.ibanNumber,
  });

  factory Iban.fromRawJson(String str) => Iban.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Iban.fromJson(Map<String, dynamic> json) => Iban(
        ibanNumber: json["ibanNumber"],
      );

  Map<String, dynamic> toJson() => {
        "ibanNumber": ibanNumber,
      };
}

class Paypal {
  String? paypalNumber;

  Paypal({
    this.paypalNumber,
  });

  factory Paypal.fromRawJson(String str) => Paypal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Paypal.fromJson(Map<String, dynamic> json) => Paypal(
        paypalNumber: json["paypalNumber"],
      );

  Map<String, dynamic> toJson() => {
        "paypalNumber": paypalNumber,
      };
}

class QrCode {
  String? qrCodeImage;

  QrCode({
    this.qrCodeImage,
  });

  factory QrCode.fromRawJson(String str) => QrCode.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QrCode.fromJson(Map<String, dynamic> json) => QrCode(
        qrCodeImage: json["qrCodeImage"],
      );

  Map<String, dynamic> toJson() => {
        "qrCodeImage": qrCodeImage,
      };
}

class Upi {
  String? upiNumber;

  Upi({
    this.upiNumber,
  });

  factory Upi.fromRawJson(String str) => Upi.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Upi.fromJson(Map<String, dynamic> json) => Upi(
        upiNumber: json["upiNumber"],
      );

  Map<String, dynamic> toJson() => {
        "upiNumber": upiNumber,
      };
}
