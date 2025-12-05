import 'dart:convert';

class QuickOrderSetupAddMeasurement {
  bool? ownFlag;
  String? name;
  String? gender;
  String? categoriename;
  List<Measurement>? measurements;

  QuickOrderSetupAddMeasurement({
    this.ownFlag,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
  });

  factory QuickOrderSetupAddMeasurement.fromRawJson(String str) =>
      QuickOrderSetupAddMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddMeasurement.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupAddMeasurement(
        ownFlag: json["ownFlag"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null
            ? []
            : List<Measurement>.from(
                json["measurements"]!.map((x) => Measurement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ownFlag": ownFlag,
        "name": name,
        "gender": gender,
        "categoriename": categoriename,
        "measurements": measurements == null
            ? []
            : List<dynamic>.from(measurements!.map((x) => x.toJson())),
      };
  QuickOrderSetupAddMeasurement copyWith({
    bool? ownFlag,
    String? name,
    String? gender,
    String? categoriename,
    List<Measurement>? measurements,
  }) {
    return QuickOrderSetupAddMeasurement(
      ownFlag: ownFlag ?? this.ownFlag,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      categoriename: categoriename ?? this.categoriename,
      measurements: measurements ?? this.measurements,
    );
  }
}

class Measurement {
  String? name;
  String? mesurmentImage;

  Measurement({
    this.name,
    this.mesurmentImage,
  });

  factory Measurement.fromRawJson(String str) =>
      Measurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Measurement.fromJson(Map<String, dynamic> json) => Measurement(
        name: json["name"],
        mesurmentImage: json["mesurmentImage"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurmentImage": mesurmentImage,
      };
}
