import 'dart:convert';

class QuickOrderAddSpcInstResponse {
  String? message;
  String? customerId;
  String? storeId;
  List<UpdatedProduct>? products;

  QuickOrderAddSpcInstResponse({
    this.message,
    this.customerId,
    this.storeId,
    this.products,
  });

  factory QuickOrderAddSpcInstResponse.fromRawJson(String str) =>
      QuickOrderAddSpcInstResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderAddSpcInstResponse.fromJson(Map<String, dynamic> json) => QuickOrderAddSpcInstResponse(
        message: json["message"],
        customerId: json["customerID"],
        storeId: json["storeID"],
        products: json["updatedProducts"] != null && json["updatedProducts"].toString() != "[]"
            ? json["updatedProducts"] is List
                ? List<UpdatedProduct>.from(json["updatedProducts"]!.map((x) => UpdatedProduct.fromJson(x)))
                : [UpdatedProduct.fromJson(json["updatedProducts"])]
            : json["createdProducts"] != null && json["createdProducts"].toString() != "[]"
                ? json["createdProducts"] is List
                    ? List<UpdatedProduct>.from(json["createdProducts"]!.map((x) => UpdatedProduct.fromJson(x)))
                    : [UpdatedProduct.fromJson(json["createdProducts"])]
                : [],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "customerID": customerId,
        "storeID": storeId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Products {
  UpdatedProduct? updatedProduct;

  Products({
    this.updatedProduct,
  });

  factory Products.fromRawJson(String str) => Products.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Products.fromJson(Map<String, dynamic> json) => Products(
        updatedProduct: json["updatedProduct"] != null
            ? UpdatedProduct.fromJson(json["updatedProduct"])
            : json['savedProduct'] != null
                ? UpdatedProduct.fromJson(json['savedProduct'])
                : null,
      );

  Map<String, dynamic> toJson() => {
        "updatedProduct": updatedProduct?.toJson(),
      };
}

class UpdatedProduct {
  String? productId;
  String? name;
  List<SpecialInstruction>? specialInstructions;
  String? id;

  UpdatedProduct({
    this.productId,
    this.name,
    this.specialInstructions,
    this.id,
  });

  factory UpdatedProduct.fromRawJson(String str) => UpdatedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedProduct.fromJson(Map<String, dynamic> json) => UpdatedProduct(
        productId: json["productId"],
        name: json["name"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
        "_id": id,
      };
}

class SpecialInstruction {
  List<String>? instructionPhoto;
  List<String>? instructionNotes;
  List<String>? instructionVoice;
  List<String>? instructionHandNotes;
  String? id;

  SpecialInstruction({
    this.instructionPhoto,
    this.instructionNotes,
    this.instructionVoice,
    this.instructionHandNotes,
    this.id,
  });

  factory SpecialInstruction.fromRawJson(String str) => SpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstruction.fromJson(Map<String, dynamic> json) => SpecialInstruction(
        instructionPhoto:
            json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes:
            json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice:
            json["instructionVoice"] == null ? [] : List<String>.from(json["instructionVoice"]!.map((x) => x)),
        instructionHandNotes:
            json["instructionHandNotes"] == null ? [] : List<String>.from(json["instructionHandNotes"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "instructionPhoto": instructionPhoto == null ? [] : List<dynamic>.from(instructionPhoto!.map((x) => x)),
        "instructionNotes": instructionNotes == null ? [] : List<dynamic>.from(instructionNotes!.map((x) => x)),
        "instructionVoice": instructionVoice == null ? [] : List<dynamic>.from(instructionVoice!.map((x) => x)),
        "instructionHandNotes":
            instructionHandNotes == null ? [] : List<dynamic>.from(instructionHandNotes!.map((x) => x)),
        "_id": id,
      };
}
