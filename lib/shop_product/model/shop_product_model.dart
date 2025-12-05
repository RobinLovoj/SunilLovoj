class ShopProductModel {
  String? id;
  String? fabDashNumber;
  String? fabImage;
  String? fabricName;
  String? description;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricType;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<String>? location;
  int? fabricPrice;
  List<int>? rollLength;
  List<int>? rollDiscount;
  List<int>? rollPrice;
  List<int>? totalRollsPrice;

  ShopProductModel({
    this.id,
    this.fabDashNumber,
    this.fabImage,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.location,
    this.fabricPrice,
    this.rollLength,
    this.rollDiscount,
    this.rollPrice,
    this.totalRollsPrice,
    this.fabricName,
    this.description,
  });

  ShopProductModel copyWith({
    String? id,
    String? fabDashNumber,
    String? fabImage,
    List<String>? fabricCategory,
    List<String>? fabricBrand,
    List<String>? fabricColor,
    List<String>? fabricSubCategory,
    List<String>? fabricMaterial,
    List<String>? fabricPattern,
    List<String>? fabricType,
    List<String>? fabricCharacteristics,
    List<String>? fabricSeason,
    List<String>? location,
    int? fabricPrice,
    List<int>? rollLength,
    List<int>? rollDiscount,
    List<int>? rollPrice,
    List<int>? totalRollsPrice,
  }) {
    return ShopProductModel(
      id: id ?? this.id,
      fabDashNumber: fabDashNumber ?? this.fabDashNumber,
      fabImage: fabImage ?? this.fabImage,
      fabricCategory: fabricCategory ?? this.fabricCategory,
      fabricBrand: fabricBrand ?? this.fabricBrand,
      fabricColor: fabricColor ?? this.fabricColor,
      fabricSubCategory: fabricSubCategory ?? this.fabricSubCategory,
      fabricMaterial: fabricMaterial ?? this.fabricMaterial,
      fabricPattern: fabricPattern ?? this.fabricPattern,
      fabricType: fabricType ?? this.fabricType,
      fabricCharacteristics:
          fabricCharacteristics ?? this.fabricCharacteristics,
      fabricSeason: fabricSeason ?? this.fabricSeason,
      location: location ?? this.location,
      fabricPrice: fabricPrice ?? this.fabricPrice,
      rollLength: rollLength ?? this.rollLength,
      rollDiscount: rollDiscount ?? this.rollDiscount,
      rollPrice: rollPrice ?? this.rollPrice,
      totalRollsPrice: totalRollsPrice ?? this.totalRollsPrice,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fabDashNumber': fabDashNumber,
      'fabImage': fabImage,
      'fabricCategory': fabricCategory,
      'fabricBrand': fabricBrand,
      'fabricColor': fabricColor,
      'fabricSubCategory': fabricSubCategory,
      'fabricMaterial': fabricMaterial,
      'fabricPattern': fabricPattern,
      'fabricType': fabricType,
      'fabricCharacteristics': fabricCharacteristics,
      'fabricSeason': fabricSeason,
      'location': location,
      'fabricPrice': fabricPrice,
      'rollLength': rollLength,
      'rollDiscount': rollDiscount,
      'rollPrice': rollPrice,
      'totalRollsPrice': totalRollsPrice,
    };
  }

  factory ShopProductModel.fromJson(Map<String, dynamic> json) {
    return ShopProductModel(
      id: json['_id'] as String?,
      description: json['fabDescription'] as String?,
      fabricName: json['fabName'] as String?,
      fabDashNumber: json['fabDashNumber'] as String?,
      fabImage: json['fabImage'] as String?,
      fabricCategory: (json['fabricCategory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricBrand: (json['fabricBrand'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricColor: (json['fabricColor'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricSubCategory: (json['fabricSubCategory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricMaterial: (json['fabricMaterial'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricPattern: (json['fabricPattern'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricType: (json['fabricType'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricCharacteristics: (json['fabricCharacteristics'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricSeason: (json['fabricSeason'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      location: (json['location'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fabricPrice: json['fabricPrice'] as int?,
      rollLength:
          (json['rollLength'] as List<dynamic>?)?.map((e) => e as int).toList(),
      rollDiscount: (json['rollDiscount'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList(),
      rollPrice:
          (json['rollPrice'] as List<dynamic>?)?.map((e) => e as int).toList(),
      totalRollsPrice: (json['totalRollsPrice'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList(),
    );
  }

  @override
  String toString() =>
      "Fabrics(id: $id,fabDashNumber: $fabDashNumber,fabImage: $fabImage,fabricCategory: $fabricCategory,fabricBrand: $fabricBrand,fabricColor: $fabricColor,fabricSubCategory: $fabricSubCategory,fabricMaterial: $fabricMaterial,fabricPattern: $fabricPattern,fabricType: $fabricType,fabricCharacteristics: $fabricCharacteristics,fabricSeason: $fabricSeason,location: $location,fabricPrice: $fabricPrice,rollLength: $rollLength,rollDiscount: $rollDiscount,rollPrice: $rollPrice,totalRollsPrice: $totalRollsPrice)";

  @override
  int get hashCode => Object.hash(
        id,
        fabDashNumber,
        fabImage,
        fabricCategory,
        fabricBrand,
        fabricColor,
        fabricSubCategory,
        fabricMaterial,
        fabricPattern,
        fabricType,
        fabricCharacteristics,
        fabricSeason,
        location,
        fabricPrice,
        rollLength,
        rollDiscount,
        rollPrice,
        totalRollsPrice,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShopProductModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          fabDashNumber == other.fabDashNumber &&
          fabImage == other.fabImage &&
          fabricCategory == other.fabricCategory &&
          fabricBrand == other.fabricBrand &&
          fabricColor == other.fabricColor &&
          fabricSubCategory == other.fabricSubCategory &&
          fabricMaterial == other.fabricMaterial &&
          fabricPattern == other.fabricPattern &&
          fabricType == other.fabricType &&
          fabricCharacteristics == other.fabricCharacteristics &&
          fabricSeason == other.fabricSeason &&
          location == other.location &&
          fabricPrice == other.fabricPrice &&
          rollLength == other.rollLength &&
          rollDiscount == other.rollDiscount &&
          rollPrice == other.rollPrice &&
          totalRollsPrice == other.totalRollsPrice;
}
