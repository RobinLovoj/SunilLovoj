import 'dart:convert';

class ProductRoleModel {
  bool? success;
  String? message;
  Data? data;

  ProductRoleModel({
    this.success,
    this.message,
    this.data,
  });

  factory ProductRoleModel.fromRawJson(String str) => ProductRoleModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductRoleModel.fromJson(Map<String, dynamic> json) => ProductRoleModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  List<CombinedRollList>? combinedRollList;
  Roll? singleRoll;
  String? perMeterPrice;
  String? fabricDiscountRate;

  Data({
    this.combinedRollList,
    this.singleRoll,
    this.perMeterPrice,
    this.fabricDiscountRate,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        combinedRollList: json["combinedRollList"] == null
            ? []
            : List<CombinedRollList>.from(json["combinedRollList"]!.map((x) => CombinedRollList.fromJson(x))),
        singleRoll: json["singleRoll"] == null ? null : Roll.fromJson(json["singleRoll"]),
        perMeterPrice: json["perMeterPrice"].toString(),
        fabricDiscountRate: json["fabricDiscountRate"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "combinedRollList":
            combinedRollList == null ? [] : List<dynamic>.from(combinedRollList!.map((x) => x.toJson())),
        "singleRoll": singleRoll?.toJson(),
        "perMeterPrice": perMeterPrice,
        "fabricDiscountRate": fabricDiscountRate,
      };
}

class CombinedRollList {
  List<SelectedRoll>? selectedRolls;
  String? priceBeforeDiscount;
  String? priceAfterDiscount;
  String? totalInMeters;

  CombinedRollList({
    this.selectedRolls,
    this.priceBeforeDiscount,
    this.priceAfterDiscount,
    this.totalInMeters,
  });

  factory CombinedRollList.fromRawJson(String str) => CombinedRollList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CombinedRollList.fromJson(Map<String, dynamic> json) => CombinedRollList(
        selectedRolls: json["selectedRolls"] == null
            ? []
            : List<SelectedRoll>.from(json["selectedRolls"]!.map((x) => SelectedRoll.fromJson(x))),
        priceBeforeDiscount: json["priceBeforeDiscount"].toString(),
        priceAfterDiscount: json["priceAfterDiscount"].toString(),
        totalInMeters: json["totalInMeters"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "selectedRolls": selectedRolls == null ? [] : List<dynamic>.from(selectedRolls!.map((x) => x.toJson())),
        "priceBeforeDiscount": priceBeforeDiscount,
        "priceAfterDiscount": priceAfterDiscount,
        "totalInMeters": totalInMeters,
      };
}

class SelectedRoll {
  Roll? roll;

  SelectedRoll({
    this.roll,
  });

  factory SelectedRoll.fromRawJson(String str) => SelectedRoll.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SelectedRoll.fromJson(Map<String, dynamic> json) => SelectedRoll(
        roll: json["roll"] == null ? null : Roll.fromJson(json["roll"]),
      );

  Map<String, dynamic> toJson() => {
        "roll": roll?.toJson(),
      };
}

class Roll {
  String? rollLength;
  String? rollIdentity;
  String? rackNumber;
  String? stockLocation;
  String? warehouse_location;
  String? unit;
  String? id;
  String? perMeterPrice;

  Roll({
    this.rollLength,
    this.rollIdentity,
    this.rackNumber,
    this.stockLocation,
    this.warehouse_location,
    this.unit,
    this.id,
    this.perMeterPrice,
  });

  factory Roll.fromRawJson(String str) => Roll.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Roll.fromJson(Map<String, dynamic> json) => Roll(
        rollLength: json["rollLength"].toString(),
        rollIdentity: json["rollIdentity"],
        rackNumber: json["rackNumber"].toString(),
        stockLocation: json["stockLocation"],
        warehouse_location: json["warehouse_location"],
        unit: json["unit"],
        id: json["_id"],
        perMeterPrice: json["perMeterPrice"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        "rackNumber": rackNumber,
        "stockLocation": stockLocation,
        "warehouse_location": warehouse_location,
        "_id": id,
        "perMeterPrice": perMeterPrice,
      };
}
