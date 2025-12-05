import 'dart:convert';

import 'package:flutter/material.dart';

class AddFabricRequestModal {
  String? fabNumber;
  String? fabName;
  String? tilex;
  String? tiley;
  String? storeNumber;
  String? createdBy;
  String? fabricCategory;
  String? fabricSupplierContact;
  String? fabricBrand;
  String? fabImage;
  String? fabricColor;
  String? fabricQuantity;
  String? fabricComposition;
  String? fabricSubCategory;
  String? fabricMaterial;
  String? fabricPattern;
  String? fabricType;
  String? fabricCharacteristics;
  String? fabricSeason;
  String? shopType;
  String? mobileNumber;
  String? fabDashNumber;
  String? fabricDiscount;
  String? perMeterPrice;
  String? storeId;
  String? fabricPrice;
  String? totalRollsLength;
  String? rollDiscount;
  String? rollPrice;
  String? rotation;
  String? hsnsac;
  String? qrCode;
  List<RollInfo>? rollInfo;
  String? fabDescription;
  String? totalRollsPrice;
  String? fabricGsm;
  String? otherPattern;
  String? otherBrand;
  String? otherFabricType;
  String? otherMaterial;
  bool isCopy;
  bool glossy;
  String? id;

  AddFabricRequestModal({
    this.fabNumber,
    this.fabName,
    this.tilex,
    this.tiley,
    this.hsnsac,
    this.storeNumber,
    this.createdBy,
    this.fabricCategory = 'Shirting',
    this.fabricSupplierContact,
    this.fabricBrand,
    this.fabImage,
    this.fabricColor,
    this.fabricQuantity,
    this.fabricComposition,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.qrCode = '',
    this.fabricCharacteristics,
    this.fabricSeason,
    this.shopType,
    this.mobileNumber,
    this.fabDashNumber,
    this.fabricDiscount,
    this.perMeterPrice,
    this.storeId,
    this.fabricPrice,
    this.totalRollsLength,
    this.rollDiscount,
    this.rollPrice,
    this.rotation,
    this.rollInfo = const [],
    this.fabDescription,
    this.totalRollsPrice,
    this.fabricGsm,
    this.otherPattern,
    this.otherBrand,
    this.otherFabricType,
    this.otherMaterial,
    this.isCopy = false,
    this.glossy = false,
    this.id,
  });

  factory AddFabricRequestModal.fromRawJson(String str) => AddFabricRequestModal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddFabricRequestModal.fromJson(Map<String, dynamic> json) => AddFabricRequestModal(
        fabNumber: json["fabNumber"],
        fabName: json["fabName"],
        tilex: json["tilex"],
        hsnsac: json["hascode"],
        tiley: json["tiley"],
        qrCode: json["qrCodeURL"],
        rotation: json["rotation"],
        storeNumber: json["storeNumber"],
        createdBy: json["createdBy"],
        fabricCategory: json["fabricCategory"],
        fabricSupplierContact: json["fabricSupplierContact"],
        fabricBrand: json["fabricBrand"],
        fabImage: json["fabImage"],
        fabricColor: json["fabricColor"],
        fabricQuantity: json["fabricQuantity"],
        fabricComposition: json["fabricComposition"],
        fabricSubCategory: json["fabricSubCategory"],
        fabricMaterial: json["fabricMaterial"],
        fabricPattern: json["fabricPattern"],
        fabricType: json["fabricType"],
        fabricCharacteristics: json["fabricCharacteristics"],
        fabricSeason: json["fabricSeason"],
        shopType: json["shopType"],
        mobileNumber: json["mobileNumber"],
        fabDashNumber: json["fabDashNumber"],
        fabricDiscount: json["fabricDiscount"],
        perMeterPrice: json["perMeterPrice"],
        storeId: json["storeId"],
        fabricPrice: json["fabricPrice"],
        totalRollsLength: json["totalRollsLength"],
        rollDiscount: json["rollDiscount"],
        rollPrice: json["rollPrice"],
        fabDescription: json['fabDescription'],
        totalRollsPrice: json['totalRollsPrice'],
        fabricGsm: json['fabricGsm'],
        otherPattern: json['otherPattern'],
        otherBrand: json['otherBrand'],
        otherFabricType: json['otherFabricType'],
        otherMaterial: json['otherMaterial'],
        id: json['_id'],
        glossy: json['glossy'] == null ? false : json['glossy'],
        rollInfo:
            json["rollInfo"] == null ? [] : List<RollInfo>.from(json["rollInfo"]!.map((x) => RollInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "fabNumber": fabNumber,
        "fabName": fabName,
        "tilex": tilex,
        "qrCodeURL": qrCode,
        "hascode": hsnsac,
        "tiley": tiley,
        "rotation": rotation,
        "storeNumber": storeNumber,
        "createdBy": createdBy,
        "fabricCategory": fabricCategory,
        "fabricSupplierContact": fabricSupplierContact,
        "fabricBrand": fabricBrand,
        "fabImage": fabImage,
        "fabricColor": fabricColor,
        "fabricQuantity": fabricQuantity,
        "fabricComposition": fabricComposition,
        "fabricSubCategory": fabricSubCategory,
        "fabricMaterial": fabricMaterial,
        "fabricPattern": fabricPattern,
        "fabricType": fabricType,
        "fabricCharacteristics": fabricCharacteristics,
        "fabricSeason": fabricSeason,
        "shopType": shopType,
        "mobileNumber": mobileNumber,
        "fabDashNumber": fabDashNumber,
        "fabricDiscount": fabricDiscount,
        "perMeterPrice": perMeterPrice,
        "storeId": storeId,
        "fabricPrice": fabricPrice,
        "totalRollsLength": totalRollsLength,
        "rollDiscount": rollDiscount,
        "rollPrice": rollPrice,
        "fabDescription": fabDescription,
        "totalRollsPrice": totalRollsPrice,
        "fabricGsm": fabricGsm,
        "otherPattern": otherPattern,
        "otherBrand": otherBrand,
        "otherFabricType": otherFabricType,
        "otherMaterial": otherMaterial,
        "glossy": glossy,
        "_id": id,
        "rollInfo": rollInfo == null ? [] : List<dynamic>.from(rollInfo!.map((x) => x.toJson())),
      };
  @override
  String toString() {
    return 'AddFabricRequestModal(fabNumber: $fabNumber, fabName: $fabName, tilex: $tilex, tiley: $tiley, storeNumber: $storeNumber, createdBy: $createdBy, fabricCategory: $fabricCategory, fabricSupplierContact: $fabricSupplierContact, fabricBrand: $fabricBrand, fabImage: $fabImage, fabricColor: $fabricColor, fabricQuantity: $fabricQuantity, fabricComposition: $fabricComposition, fabricSubCategory: $fabricSubCategory, fabricMaterial: $fabricMaterial, fabricPattern: $fabricPattern, fabricType: $fabricType, fabricCharacteristics: $fabricCharacteristics, fabricSeason: $fabricSeason, shopType: $shopType, mobileNumber: $mobileNumber, fabDashNumber: $fabDashNumber, fabricDiscount: $fabricDiscount, perMeterPrice: $perMeterPrice, storeId: $storeId, fabricPrice: $fabricPrice, totalRollsLength: $totalRollsLength, rollDiscount: $rollDiscount, rollPrice: $rollPrice, rotation: $rotation, rollInfo: $rollInfo, fabDescription: $fabDescription, totalRollsPrice: $totalRollsPrice, fabricGsm: $fabricGsm, otherPattern: $otherPattern, otherBrand: $otherBrand, otherFabricType: $otherFabricType, otherMaterial: $otherMaterial)';
  }
}

class RollInfo {
  String? rollLength;
  String? rollIdentity;
  String? racknumber;
  String? stockLocation;
  String? warehouse_location;
  String? unit;

  RollInfo({
    this.rollLength,
    this.rollIdentity,
    this.racknumber,
    this.stockLocation,
    this.warehouse_location,
    this.unit,
  });

  RollInfo copyWith({
    String? rollLength,
    String? rollIdentity,
    String? racknumber,
    String? stockLocation,
    String? warehouse_location,
    String? unit,
  }) =>
      RollInfo(
        rollLength: rollLength ?? this.rollLength,
        rollIdentity: rollIdentity ?? this.rollIdentity,
        racknumber: racknumber ?? this.racknumber,
        stockLocation: stockLocation ?? this.stockLocation,
        warehouse_location: warehouse_location ?? this.warehouse_location,
        unit: unit ?? this.unit,
      );

  factory RollInfo.fromRawJson(String str) => RollInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RollInfo.fromJson(Map<String, dynamic> json) => RollInfo(
        rollLength: json["rollLength"] == null ? null : json["rollLength"].toString(),
        rollIdentity: json["rollIdentity"] == null ? null : json["rollIdentity"].toString(),
        racknumber: json['rackNumber'] == null ? null : json['rackNumber'].toString(),
        stockLocation: json['stockLocation'] == null ? null : json['stockLocation'].toString(),
        warehouse_location: json['warehouse_location'] == null ? null : json['warehouse_location'].toString(),
        unit: json['unit'] == null ? null : json['unit'].toString(),
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        'rackNumber': racknumber,
        'stockLocation': stockLocation,
        "warehouse_location": warehouse_location,
        "unit": unit,
      };
}

// Form fields Add
ValueNotifier<AddFabricRequestModal> addFabricForm = ValueNotifier<AddFabricRequestModal>(
  AddFabricRequestModal(
    fabricCategory: 'Shirting',
    tilex: '5',
    tiley: '5',
    rotation: '0',
  ),
);
