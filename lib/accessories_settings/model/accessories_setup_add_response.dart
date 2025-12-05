import 'dart:convert';

class AccessoriesSetupAddResponse {
  bool? success;
  String? message;
  SavedProduct? savedProduct;

  AccessoriesSetupAddResponse({
    this.success,
    this.message,
    this.savedProduct,
  });

  factory AccessoriesSetupAddResponse.fromRawJson(String str) =>
      AccessoriesSetupAddResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AccessoriesSetupAddResponse.fromJson(Map<String, dynamic> json) =>
      AccessoriesSetupAddResponse(
        success: json["success"],
        message: json["message"],
        savedProduct: json["savedProduct"] == null
            ? null
            : SavedProduct.fromJson(json["savedProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "savedProduct": savedProduct?.toJson(),
      };
}

class SavedProduct {
  String? gender;
  String? productName;
  List<String>? readymadeAccessoriesImage;
  int? quantity;
  String? hsnSacCode;
  String? productDescription;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;

  SavedProduct({
    this.gender,
    this.productName,
    this.readymadeAccessoriesImage,
    this.quantity,
    this.hsnSacCode,
    this.productDescription,
    this.id,
    this.createdAt,
    this.updatedAt,
  });

  factory SavedProduct.fromRawJson(String str) =>
      SavedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedProduct.fromJson(Map<String, dynamic> json) => SavedProduct(
        gender: json["gender"],
        productName: json["productName"],
        readymadeAccessoriesImage: json["ReadymadeAccessoriesImage"] == null
            ? []
            : List<String>.from(
                json["ReadymadeAccessoriesImage"]!.map((x) => x)),
        quantity: json["Quantity"],
        hsnSacCode: json["HSN_SAC_Code"],
        productDescription: json["Product_Description"],
        id: json["_id"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "ReadymadeAccessoriesImage": readymadeAccessoriesImage == null
            ? []
            : List<dynamic>.from(readymadeAccessoriesImage!.map((x) => x)),
        "Quantity": quantity,
        "HSN_SAC_Code": hsnSacCode,
        "Product_Description": productDescription,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
