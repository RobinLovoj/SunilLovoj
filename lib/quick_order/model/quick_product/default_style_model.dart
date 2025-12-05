import 'dart:convert';

class DefaultStyleList {
  String? message;
  List<Datum>? data;

  DefaultStyleList({
    this.message,
    this.data,
  });

  DefaultStyleList copyWith({
    String? message,
    List<Datum>? data,
  }) =>
      DefaultStyleList(
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory DefaultStyleList.fromRawJson(String str) =>
      DefaultStyleList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DefaultStyleList.fromJson(Map<String, dynamic> json) =>
      DefaultStyleList(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  String? id;
  String? catStyleName;
  String? catStyleNumber;
  bool? flag;
  String? styleImage;
  String? productId;
  String? categoryId;
  String? subcategoryId;

  Datum({
    this.id,
    this.catStyleName,
    this.catStyleNumber,
    this.flag,
    this.styleImage,
    this.productId,
    this.categoryId,
    this.subcategoryId,
  });

  Datum copyWith({
    String? id,
    String? catStyleName,
    String? catStyleNumber,
    bool? flag,
    String? styleImage,
    String? productId,
    String? categoryId,
    String? subcategoryId,
  }) =>
      Datum(
        id: id ?? this.id,
        catStyleName: catStyleName ?? this.catStyleName,
        catStyleNumber: catStyleNumber ?? this.catStyleNumber,
        flag: flag ?? this.flag,
        styleImage: styleImage ?? this.styleImage,
        productId: productId ?? this.productId,
        categoryId: categoryId ?? this.categoryId,
        subcategoryId: subcategoryId ?? this.subcategoryId,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        flag: json["flag"],
        styleImage: json["styleImage"],
        productId: json["productId"],
        categoryId: json["categoryId"],
        subcategoryId: json["subcategoryId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "flag": flag,
        "styleImage": styleImage,
        "productId": productId,
        "categoryId": categoryId,
        "subcategoryId": subcategoryId,
      };
}
