import 'dart:convert';

class AccessoriesSetupGallary {
  bool? success;
  String? message;
  int? totalCount;
  ShowingResult? showingResult;
  int? page;
  List<FoundAccessory>? foundAccessories;

  AccessoriesSetupGallary({
    this.success,
    this.message,
    this.totalCount,
    this.showingResult,
    this.page,
    this.foundAccessories,
  });

  factory AccessoriesSetupGallary.fromRawJson(String str) => AccessoriesSetupGallary.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AccessoriesSetupGallary.fromJson(Map<String, dynamic> json) => AccessoriesSetupGallary(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        page: json["page"],
        foundAccessories: json["foundAccessories"] == null ? [] : List<FoundAccessory>.from(json["foundAccessories"]!.map((x) => FoundAccessory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "showingResult": showingResult?.toJson(),
        "page": page,
        "foundAccessories": foundAccessories == null ? [] : List<dynamic>.from(foundAccessories!.map((x) => x.toJson())),
      };
}

class FoundAccessory {
  String? id;
  String? storeId;
  bool? seen;
  String? gender;
  String? productName;
  String? accessoriesNumber;
  int? accessoriesPrice;
  List<String>? readymadeAccessoriesImage;
  String? quantity;
  String? hsnSacCode;
  String? productDescription;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  FoundAccessory({
    this.id,
    this.storeId,
    this.seen,
    this.gender,
    this.productName,
    this.accessoriesNumber,
    this.accessoriesPrice,
    this.readymadeAccessoriesImage,
    this.quantity,
    this.hsnSacCode,
    this.productDescription,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory FoundAccessory.fromRawJson(String str) => FoundAccessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FoundAccessory.fromJson(Map<String, dynamic> json) => FoundAccessory(
        id: json["_id"],
        storeId: json["storeId"],
        seen: json["seen"],
        gender: json["gender"],
        productName: json["productName"],
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"],
        readymadeAccessoriesImage: json["ReadymadeAccessoriesImage"] == null ? [] : List<String>.from(json["ReadymadeAccessoriesImage"]!.map((x) => x)),
        quantity: json["Quantity"].toString(),
        hsnSacCode: json["HSN_SAC_Code"],
        productDescription: json["Product_Description"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "seen": seen,
        "gender": gender,
        "productName": productName,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "ReadymadeAccessoriesImage": readymadeAccessoriesImage == null ? [] : List<dynamic>.from(readymadeAccessoriesImage!.map((x) => x)),
        "Quantity": quantity,
        "HSN_SAC_Code": hsnSacCode,
        "Product_Description": productDescription,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ShowingResult {
  int? from;
  int? to;

  ShowingResult({
    this.from,
    this.to,
  });

  factory ShowingResult.fromRawJson(String str) => ShowingResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
