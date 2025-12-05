class AddFabricRollModal {
  final bool success;
  final String message;
  final Fabric fabric;

  AddFabricRollModal({
    required this.success,
    required this.message,
    required this.fabric,
  });

  AddFabricRollModal copyWith({
    bool? success,
    String? message,
    Fabric? fabric,
  }) =>
      AddFabricRollModal(
        success: success ?? this.success,
        message: message ?? this.message,
        fabric: fabric ?? this.fabric,
      );
}

class Fabric {
  final String storeId;
  final String fabNumber;
  final String fabDashNumber;
  final String fabName;
  final String fabImage;
  final int tilex;
  final int tiley;
  final int contrast;
  final int brightness;
  final bool glossy;
  final String storeNumber;
  final String mobileNumber;
  final String fabricSupplierContact;
  final List<String> fabricCategory;
  final List<String> fabricBrand;
  final List<String> fabricColor;
  final String shopType;
  final List<String> fabricComposition;
  final List<String> fabricSubCategory;
  final List<String> fabricMaterial;
  final List<String> fabricPattern;
  final List<String> fabricType;
  final List<String> fabricCharacteristics;
  final List<String> fabricSeason;
  final List<dynamic> deliveryTime;
  final List<dynamic> location;
  final List<String> fabricQuantity;
  final int fabricPrice;
  final int totalRollsLength;
  final int perMeterPrice;
  final int fabricDiscount;
  final List<int> rollDiscount;
  final List<RollInfo> rollInfo;
  final List<int> rollPrice;
  final List<int> totalRollsPrice;
  // final String description;
  final String createdBy;
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Fabric({
    required this.storeId,
    required this.fabNumber,
    required this.fabDashNumber,
    required this.fabName,
    required this.fabImage,
    required this.tilex,
    required this.tiley,
    required this.contrast,
    required this.brightness,
    required this.glossy,
    required this.storeNumber,
    required this.mobileNumber,
    required this.fabricSupplierContact,
    required this.fabricCategory,
    required this.fabricBrand,
    required this.fabricColor,
    required this.shopType,
    required this.fabricComposition,
    required this.fabricSubCategory,
    required this.fabricMaterial,
    required this.fabricPattern,
    required this.fabricType,
    required this.fabricCharacteristics,
    required this.fabricSeason,
    required this.deliveryTime,
    required this.location,
    required this.fabricQuantity,
    required this.fabricPrice,
    required this.totalRollsLength,
    required this.perMeterPrice,
    required this.fabricDiscount,
    required this.rollDiscount,
    required this.rollInfo,
    required this.rollPrice,
    required this.totalRollsPrice,
    // required this.description,
    required this.createdBy,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  Fabric copyWith({
    String? storeId,
    String? fabNumber,
    String? fabDashNumber,
    String? fabName,
    String? fabImage,
    int? tilex,
    int? tiley,
    int? contrast,
    int? brightness,
    bool? glossy,
    String? storeNumber,
    String? mobileNumber,
    String? fabricSupplierContact,
    List<String>? fabricCategory,
    List<String>? fabricBrand,
    List<String>? fabricColor,
    String? shopType,
    List<String>? fabricComposition,
    List<String>? fabricSubCategory,
    List<String>? fabricMaterial,
    List<String>? fabricPattern,
    List<String>? fabricType,
    List<String>? fabricCharacteristics,
    List<String>? fabricSeason,
    List<dynamic>? deliveryTime,
    List<dynamic>? location,
    List<String>? fabricQuantity,
    int? fabricPrice,
    int? totalRollsLength,
    int? perMeterPrice,
    int? fabricDiscount,
    List<int>? rollDiscount,
    List<RollInfo>? rollInfo,
    List<int>? rollPrice,
    List<int>? totalRollsPrice,
    // String? description,
    String? createdBy,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Fabric(
        storeId: storeId ?? this.storeId,
        fabNumber: fabNumber ?? this.fabNumber,
        fabDashNumber: fabDashNumber ?? this.fabDashNumber,
        fabName: fabName ?? this.fabName,
        fabImage: fabImage ?? this.fabImage,
        tilex: tilex ?? this.tilex,
        tiley: tiley ?? this.tiley,
        contrast: contrast ?? this.contrast,
        brightness: brightness ?? this.brightness,
        glossy: glossy ?? this.glossy,
        storeNumber: storeNumber ?? this.storeNumber,
        mobileNumber: mobileNumber ?? this.mobileNumber,
        fabricSupplierContact:
            fabricSupplierContact ?? this.fabricSupplierContact,
        fabricCategory: fabricCategory ?? this.fabricCategory,
        fabricBrand: fabricBrand ?? this.fabricBrand,
        fabricColor: fabricColor ?? this.fabricColor,
        shopType: shopType ?? this.shopType,
        fabricComposition: fabricComposition ?? this.fabricComposition,
        fabricSubCategory: fabricSubCategory ?? this.fabricSubCategory,
        fabricMaterial: fabricMaterial ?? this.fabricMaterial,
        fabricPattern: fabricPattern ?? this.fabricPattern,
        fabricType: fabricType ?? this.fabricType,
        fabricCharacteristics:
            fabricCharacteristics ?? this.fabricCharacteristics,
        fabricSeason: fabricSeason ?? this.fabricSeason,
        deliveryTime: deliveryTime ?? this.deliveryTime,
        location: location ?? this.location,
        fabricQuantity: fabricQuantity ?? this.fabricQuantity,
        fabricPrice: fabricPrice ?? this.fabricPrice,
        totalRollsLength: totalRollsLength ?? this.totalRollsLength,
        perMeterPrice: perMeterPrice ?? this.perMeterPrice,
        fabricDiscount: fabricDiscount ?? this.fabricDiscount,
        rollDiscount: rollDiscount ?? this.rollDiscount,
        rollInfo: rollInfo ?? this.rollInfo,
        rollPrice: rollPrice ?? this.rollPrice,
        totalRollsPrice: totalRollsPrice ?? this.totalRollsPrice,
        // description: description ?? this.description,
        createdBy: createdBy ?? this.createdBy,
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );
}

class RollInfo {
  final int rollLength;
  final String rollIdentity;
  final String id;

  RollInfo({
    required this.rollLength,
    required this.rollIdentity,
    required this.id,
  });

  RollInfo copyWith({
    int? rollLength,
    String? rollIdentity,
    String? id,
  }) =>
      RollInfo(
        rollLength: rollLength ?? this.rollLength,
        rollIdentity: rollIdentity ?? this.rollIdentity,
        id: id ?? this.id,
      );
}

class AddFabricRollModel {
  bool? success;
  String? message;
  Fabric? fabric;

  AddFabricRollModel({
    this.success,
    this.message,
    this.fabric,
  });

  AddFabricRollModel copyWith({
    bool? success,
    String? message,
    Fabric? fabric,
  }) =>
      AddFabricRollModel(
        success: success ?? this.success,
        message: message ?? this.message,
        fabric: fabric ?? this.fabric,
      );
}
