import 'dart:convert';

class MasterTailorQrCodeResponseModel {
    final bool? success;
    final String? message;
    final Productqr? productqr;

    MasterTailorQrCodeResponseModel({
        this.success,
        this.message,
        this.productqr,
    });

    factory MasterTailorQrCodeResponseModel.fromRawJson(String str) => MasterTailorQrCodeResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MasterTailorQrCodeResponseModel.fromJson(Map<String, dynamic> json) => MasterTailorQrCodeResponseModel(
        success: json["success"],
        message: json["message"],
        productqr: json["productqr"] == null ? null : Productqr.fromJson(json["productqr"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "productqr": productqr?.toJson(),
    };
}

class Productqr {
    final String? id;
    final String? orderNumber;
    final String? fabricImage;
    final String? fabricName;
    final String? fabricMaterial;
    final String? productName;
    final String? productNumber;
    final String? quantity;
    final String? unit;
    final String? orderId;
    final String? productId;
    final DateTime? deliveryDate;
    final List<Qr>? qr;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final int? v;
    final String? qrcodeUrl;

    Productqr({
        this.id,
        this.orderNumber,
        this.fabricImage,
        this.fabricName,
        this.fabricMaterial,
        this.productName,
        this.productNumber,
        this.quantity,
        this.unit,
        this.orderId,
        this.productId,
        this.deliveryDate,
        this.qr,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.qrcodeUrl,
    });

    factory Productqr.fromRawJson(String str) => Productqr.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Productqr.fromJson(Map<String, dynamic> json) => Productqr(
        id: json["_id"],
        orderNumber: json["orderNumber"],
        fabricImage: json["fabric_image"],
        fabricName: json["fabric_name"],
        fabricMaterial: json["fabric_material"],
        productName: json["product_name"],
        productNumber: json["product_number"],
        quantity: json["quantity"],
        unit: json["unit"],
        orderId: json["orderId"],
        productId: json["productId"],
        deliveryDate: json["delivery_date"] == null ? null : DateTime.parse(json["delivery_date"]),
        qr: json["Qr"] == null ? [] : List<Qr>.from(json["Qr"]!.map((x) => Qr.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        qrcodeUrl: json["qrcode_url"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "orderNumber": orderNumber,
        "fabric_image": fabricImage,
        "fabric_name": fabricName,
        "fabric_material": fabricMaterial,
        "product_name": productName,
        "product_number": productNumber,
        "quantity": quantity,
        "unit": unit,
        "orderId": orderId,
        "productId": productId,
        "delivery_date": deliveryDate?.toIso8601String(),
        "Qr": qr == null ? [] : List<dynamic>.from(qr!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "qrcode_url": qrcodeUrl,
    };
}

class Qr {
    final QrScanBy? qrScanBy;
    final String? id;

    Qr({
        this.qrScanBy,
        this.id,
    });

    factory Qr.fromRawJson(String str) => Qr.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Qr.fromJson(Map<String, dynamic> json) => Qr(
        qrScanBy: json["qr_scan_by"] == null ? null : QrScanBy.fromJson(json["qr_scan_by"]),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "qr_scan_by": qrScanBy?.toJson(),
        "_id": id,
    };
}

class QrScanBy {
    final bool? mastertailor;
    final bool? cutter;

    QrScanBy({
        this.mastertailor,
        this.cutter,
    });

    factory QrScanBy.fromRawJson(String str) => QrScanBy.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory QrScanBy.fromJson(Map<String, dynamic> json) => QrScanBy(
        mastertailor: json["mastertailor"],
        cutter: json["cutter"],
    );

    Map<String, dynamic> toJson() => {
        "mastertailor": mastertailor,
        "cutter": cutter,
    };
}
