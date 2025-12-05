import 'dart:convert';

class GetFabricModel {
  bool? success;
  String? message;
  List<GettingFabItem>? gettingFabItem;

  GetFabricModel({
    this.success,
    this.message,
    this.gettingFabItem,
  });

  GetFabricModel copyWith({
    bool? success,
    String? message,
    List<GettingFabItem>? gettingFabItem,
  }) =>
      GetFabricModel(
        success: success ?? this.success,
        message: message ?? this.message,
        gettingFabItem: gettingFabItem ?? this.gettingFabItem,
      );

  factory GetFabricModel.fromRawJson(String str) =>
      GetFabricModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetFabricModel.fromJson(Map<String, dynamic> json) => GetFabricModel(
        success: json["success"],
        message: json["message"],
        gettingFabItem: json["data"] == null
            ? []
            : List<GettingFabItem>.from(
                json["data"]!.map((x) => GettingFabItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": gettingFabItem == null
            ? []
            : List<dynamic>.from(gettingFabItem!.map((x) => x.toJson())),
      };
}

class GettingFabItem {
  String? id;
  String? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricComposition;
  List<dynamic>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricTypes;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<String>? fabricGsm;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  GettingFabItem({
    this.id,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricComposition,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricTypes,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricGsm,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  GettingFabItem copyWith({
    String? id,
    String? fabricCategory,
    List<String>? fabricBrand,
    List<String>? fabricColor,
    List<String>? fabricComposition,
    List<dynamic>? fabricSubCategory,
    List<String>? fabricMaterial,
    List<String>? fabricPattern,
    List<String>? fabricTypes,
    List<String>? fabricCharacteristics,
    List<String>? fabricSeason,
    List<String>? fabricGsm,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      GettingFabItem(
        id: id ?? this.id,
        fabricCategory: fabricCategory ?? this.fabricCategory,
        fabricBrand: fabricBrand ?? this.fabricBrand,
        fabricColor: fabricColor ?? this.fabricColor,
        fabricComposition: fabricComposition ?? this.fabricComposition,
        fabricSubCategory: fabricSubCategory ?? this.fabricSubCategory,
        fabricMaterial: fabricMaterial ?? this.fabricMaterial,
        fabricPattern: fabricPattern ?? this.fabricPattern,
        fabricTypes: fabricTypes ?? this.fabricTypes,
        fabricCharacteristics:
            fabricCharacteristics ?? this.fabricCharacteristics,
        fabricSeason: fabricSeason ?? this.fabricSeason,
        fabricGsm: fabricGsm ?? this.fabricGsm,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory GettingFabItem.fromRawJson(String str) =>
      GettingFabItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GettingFabItem.fromJson(Map<String, dynamic> json) => GettingFabItem(
        id: json["_id"],
        fabricCategory: json["fabricCategory"],
        fabricBrand: json["fabricBrand"] == null
            ? []
            : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null
            ? []
            : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricComposition: json["fabricComposition"] == null
            ? []
            : List<String>.from(json["fabricComposition"]!.map((x) => x)),
        fabricSubCategory: json["fabricSubCategory"] == null
            ? []
            : List<dynamic>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null
            ? []
            : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null
            ? []
            : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        fabricTypes: json["fabricTypes"] == null
            ? []
            : List<String>.from(json["fabricTypes"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null
            ? []
            : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null
            ? []
            : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        fabricGsm: json["fabricGsm"] == null
            ? []
            : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabricCategory": fabricCategory,
        "fabricBrand": fabricBrand == null
            ? []
            : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null
            ? []
            : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricComposition": fabricComposition == null
            ? []
            : List<dynamic>.from(fabricComposition!.map((x) => x)),
        "fabricSubCategory": fabricSubCategory == null
            ? []
            : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null
            ? []
            : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricPattern": fabricPattern == null
            ? []
            : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabricTypes": fabricTypes == null
            ? []
            : List<dynamic>.from(fabricTypes!.map((x) => x)),
        "fabricCharacteristics": fabricCharacteristics == null
            ? []
            : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null
            ? []
            : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricGsm": fabricGsm == null
            ? []
            : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
