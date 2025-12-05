import 'dart:convert';

class MeasurementItemList {
  String? message;
  Data? data;

  MeasurementItemList({
    this.message,
    this.data,
  });

  MeasurementItemList copyWith({
    String? message,
    Data? data,
  }) =>
      MeasurementItemList(
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory MeasurementItemList.fromRawJson(String str) =>
      MeasurementItemList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementItemList.fromJson(Map<String, dynamic> json) =>
      MeasurementItemList(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? id;
  String? name;
  String? gender;
  List<Category>? categories;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.name,
    this.gender,
    this.categories,
    this.createdAt,
    this.updatedAt,
  });

  Data copyWith({
    String? id,
    String? name,
    String? gender,
    List<Category>? categories,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        gender: gender ?? this.gender,
        categories: categories ?? this.categories,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        name: json["name"],
        gender: json["gender"],
        categories: json["categories"] == null
            ? []
            : List<Category>.from(
                json["categories"]!.map((x) => Category.fromJson(x))),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "gender": gender,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class Category {
  String? name;
  List<Mesurment>? mesurments;
  String? id;

  Category({
    this.name,
    this.mesurments,
    this.id,
  });

  Category copyWith({
    String? name,
    List<Mesurment>? mesurments,
    String? id,
  }) =>
      Category(
        name: name ?? this.name,
        mesurments: mesurments ?? this.mesurments,
        id: id ?? this.id,
      );

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(
                json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurments": mesurments == null
            ? []
            : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Mesurment {
  String? name;
  String? mesurmentImage;
  String? id;

  Mesurment({
    this.name,
    this.mesurmentImage,
    this.id,
  });

  Mesurment copyWith({
    String? name,
    String? mesurmentImage,
    String? id,
  }) =>
      Mesurment(
        name: name ?? this.name,
        mesurmentImage: mesurmentImage ?? this.mesurmentImage,
        id: id ?? this.id,
      );

  factory Mesurment.fromRawJson(String str) =>
      Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        name: json["name"],
        mesurmentImage: json["mesurmentImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurmentImage": mesurmentImage,
        "_id": id,
      };
}
