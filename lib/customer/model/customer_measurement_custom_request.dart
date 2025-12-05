import 'dart:convert';

class CustomerMeasurementCustomRequest {
  String? customerId;
  List<CategoryRequest>? categories;

  CustomerMeasurementCustomRequest({
    this.customerId,
    this.categories,
  });

  factory CustomerMeasurementCustomRequest.fromRawJson(String str) =>
      CustomerMeasurementCustomRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerMeasurementCustomRequest.fromJson(
          Map<String, dynamic> json) =>
      CustomerMeasurementCustomRequest(
        customerId: json["customerId"],
        categories: json["categories"] == null
            ? []
            : List<CategoryRequest>.from(
                json["categories"]!.map((x) => CategoryRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
      };
}

class CategoryRequest {
  String? name;
  List<MesurmentRequest>? mesurments;

  CategoryRequest({
    this.name,
    this.mesurments,
  });

  factory CategoryRequest.fromRawJson(String str) =>
      CategoryRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryRequest.fromJson(Map<String, dynamic> json) =>
      CategoryRequest(
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<MesurmentRequest>.from(
                json["mesurments"]!.map((x) => MesurmentRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurments": mesurments == null
            ? []
            : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
      };
}

class MesurmentRequest {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? customerOwnMeasurmentImage;

  MesurmentRequest({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.customerOwnMeasurmentImage,
  });

  factory MesurmentRequest.fromRawJson(String str) =>
      MesurmentRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MesurmentRequest.fromJson(Map<String, dynamic> json) =>
      MesurmentRequest(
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
