import 'dart:convert';

class QuickOrderAddMeasurment {
  String? customerId;
  List<Product>? products;

  QuickOrderAddMeasurment({
    this.customerId,
    this.products,
  });

  factory QuickOrderAddMeasurment.fromRawJson(String str) => QuickOrderAddMeasurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderAddMeasurment.fromJson(Map<String, dynamic> json) => QuickOrderAddMeasurment(
        customerId: json["customerId"],
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  String? productId;
  String? name;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  List<Mesurment>? mesurments;

  Product({
    this.productId,
    this.name,
    this.mesurments,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["productId"],
        name: json["name"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : List<String>.from(json['MeasurmentVoiceRecording']!.map((x) => x)),
        measurmentSizePreference: json['MeasurmentSizePreference'],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "MeasurmentVoiceRecording": measurmentVoiceRecording == null ? [] : List<dynamic>.from(measurmentVoiceRecording!.map((x) => x)),
        "MeasurmentSizePreference": measurmentSizePreference,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
      };
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? customerOwnMeasurmentImage;

  Mesurment({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.customerOwnMeasurmentImage,
  });

  factory Mesurment.fromRawJson(String str) => Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
      };
}
