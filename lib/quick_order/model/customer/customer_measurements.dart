import 'dart:convert';

class CustomerMeasurements {
  String? productId;
  String? name;
  List<Mesurment>? mesurments;
  String? id;

  CustomerMeasurements({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
  });

  factory CustomerMeasurements.fromRawJson(String str) =>
      CustomerMeasurements.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerMeasurements.fromJson(Map<String, dynamic> json) =>
      CustomerMeasurements(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(
                json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "mesurments": mesurments == null
            ? []
            : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  dynamic customerOwnMeasurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? id;

  Mesurment({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.customerOwnMeasurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.id,
  });

  factory Mesurment.fromRawJson(String str) =>
      Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "_id": id,
      };
}
