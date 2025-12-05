import 'dart:convert';

class AddSpecialInstruction {
  String? customerId;
  List<Product1>? products;

  AddSpecialInstruction({
    this.customerId,
    this.products,
  });

  factory AddSpecialInstruction.fromRawJson(String str) =>
      AddSpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddSpecialInstruction.fromJson(Map<String, dynamic> json) =>
      AddSpecialInstruction(
        customerId: json["customerId"],
        products: json["products"] == null
            ? []
            : List<Product1>.from(
                json["products"]!.map((x) => Product1.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product1 {
  String? productId;
  String? name;
  List<SpecialInstruction>? specialInstructions;

  Product1({
    this.productId,
    this.name,
    this.specialInstructions,
  });

  factory Product1.fromRawJson(String str) => Product1.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product1.fromJson(Map<String, dynamic> json) => Product1(
        productId: json["productId"],
        name: json["name"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!
                .map((x) => SpecialInstruction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "specialInstructions": specialInstructions == null
            ? []
            : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
      };
}

class SpecialInstruction {
  List<String>? instructionPhoto;
  List<String>? instructionNotes;
  List<String>? instructionHandNotes;
  List<String>? instructionVoice;

  SpecialInstruction({
    this.instructionPhoto,
    this.instructionNotes,
    this.instructionHandNotes,
    this.instructionVoice,
  });

  factory SpecialInstruction.fromRawJson(String str) =>
      SpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstruction.fromJson(Map<String, dynamic> json) =>
      SpecialInstruction(
        instructionPhoto: json["instructionPhoto"] == null
            ? []
            : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes: json["instructionNotes"] == null
            ? []
            : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionHandNotes: json["instructionHandNotes"] == null
            ? []
            : List<String>.from(json["instructionHandNotes"]!.map((x) => x)),
        instructionVoice: json["instructionVoice"] == null
            ? []
            : List<String>.from(json["instructionVoice"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "instructionPhoto": instructionPhoto == null
            ? []
            : List<dynamic>.from(instructionPhoto!.map((x) => x)),
        "instructionNotes": instructionNotes == null
            ? []
            : List<dynamic>.from(instructionNotes!.map((x) => x)),
        "instructionHandNotes": instructionHandNotes == null
            ? []
            : List<dynamic>.from(instructionHandNotes!.map((x) => x)),
        "instructionVoice": instructionVoice == null
            ? []
            : List<dynamic>.from(instructionVoice!.map((x) => x)),
      };
}
