import 'dart:convert';

class StylistProductMeasurementOrContrastModel {
  List<StylistProductContrast>? productContrast;
  List<StylistProductMeasurement>? measurement;
  List<StylistProductSpecialInstruction>? specialInstruction;

  StylistProductMeasurementOrContrastModel({
    this.productContrast,
    this.measurement,
    this.specialInstruction,
  });

  factory StylistProductMeasurementOrContrastModel.fromRawJson(String str) =>
      StylistProductMeasurementOrContrastModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductMeasurementOrContrastModel.fromJson(Map<String, dynamic> json) =>
      StylistProductMeasurementOrContrastModel(
        specialInstruction: json["specialInstruction"] == null
            ? []
            : List<StylistProductSpecialInstruction>.from(json["specialInstruction"]!.map((x) => StylistProductSpecialInstruction.fromJson(x))),
        productContrast: json["productContrast"] == null
            ? []
            : List<StylistProductContrast>.from(
                json["productContrast"]!.map((x) => StylistProductContrast.fromJson(x))),
        measurement: json["measurement"] == null
            ? []
            : List<StylistProductMeasurement>.from(
                json["measurement"]!.map((x) => StylistProductMeasurement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productContrast": productContrast == null ? [] : List<dynamic>.from(productContrast!.map((x) => x.toJson())),
        "measurement": measurement == null ? [] : List<dynamic>.from(measurement!.map((x) => x.toJson())),
        "specialInstruction":
            specialInstruction == null ? [] : List<dynamic>.from(specialInstruction!.map((x) => x.toJson())),
      };
}

class StylistProductMeasurement {
  String? type;
  String? value;
  String? unit;
  String? imageUrl;
  String? alt1;
  String? alt2;
  String? context;

  StylistProductMeasurement({
    this.type,
    this.value,
    this.unit,
    this.imageUrl,
    this.alt1,
    this.alt2,
    this.context,
  });

  factory StylistProductMeasurement.fromRawJson(String str) => StylistProductMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductMeasurement.fromJson(Map<String, dynamic> json) => StylistProductMeasurement(
        type: json["type"],
        value: json["value"],
        unit: json["unit"],
        imageUrl: json["image_url"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        context: json["context"],
      );

  Map<String, dynamic> toJson() => {
        "type": type ?? '',
        "value": value ?? '',
        "unit": unit ?? 'cm',        // Default to 'cm' if null
        "image_url": imageUrl ?? '',
        "alt1": alt1 ?? '',
        "alt2": alt2 ?? '',
        "context": context ?? 'product', // Default to 'product' if null
      };
}

class StylistProductContrast {
  String? name;
  String? type;
  double? price;
  String? currency;
  String? imageUrl;
  String? fabricImageUrl;
  String? fabricId;
  String? colorCode;

  StylistProductContrast({
    this.name,
    this.type,
    this.price,
    this.currency,
    this.imageUrl,
    this.fabricImageUrl,
    this.fabricId,
    this.colorCode,
  });

  factory StylistProductContrast.fromRawJson(String str) => StylistProductContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductContrast.fromJson(Map<String, dynamic> json) => StylistProductContrast(
        name: json["name"],
        type: json["type"],
        price: json["price"]?.toDouble(),
        currency: json["currency"],
        imageUrl: json["image_url"],
        fabricImageUrl: json["fabric_image_url"],
        fabricId: json["fabric_id"],
        colorCode: json["color_code"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "type": type,
        "price": price,
        "currency": currency,
        "image_url": imageUrl,
        "fabric_image_url": fabricImageUrl,
        "fabric_id": fabricId,
        "color_code": colorCode,
      };
}

class StylistProductSpecialInstruction {
  String? name;
  List<String>? photo;
  List<String>? notes;
  List<String>? voice;
  List<String>? handNotes;

  StylistProductSpecialInstruction({
    this.name,
    this.photo,
    this.notes,
    this.voice,
    this.handNotes,
  });

  factory StylistProductSpecialInstruction.fromRawJson(String str) => StylistProductSpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductSpecialInstruction.fromJson(Map<String, dynamic> json) => StylistProductSpecialInstruction(
        name: json["name"],
        photo: json["photo"] == null ? [] : List<String>.from(json["photo"]!.map((x) => x)),
        notes: json["notes"] == null ? [] : List<String>.from(json["notes"]!.map((x) => x)),
        voice: json["voice"] == null ? [] : List<String>.from(json["voice"]!.map((x) => x)),
        handNotes: json["hand_notes"] == null ? [] : List<String>.from(json["hand_notes"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "photo": photo == null ? [] : List<dynamic>.from(photo!.map((x) => x)),
        "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x)),
        "voice": voice == null ? [] : List<dynamic>.from(voice!.map((x) => x)),
        "hand_notes": handNotes == null ? [] : List<dynamic>.from(handNotes!.map((x) => x)),
      };
}
