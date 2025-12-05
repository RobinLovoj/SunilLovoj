import 'dart:convert';

class StylistFabricCombo {
  bool? success;
  String? message;
  StylistFabricComboData? data;

  StylistFabricCombo({
    this.success,
    this.message,
    this.data,
  });

  factory StylistFabricCombo.fromRawJson(String str) => StylistFabricCombo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistFabricCombo.fromJson(Map<String, dynamic> json) => StylistFabricCombo(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : StylistFabricComboData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class StylistFabricComboData {
  List<StylistCombinedRollList>? combinedRollList;
  StylistFabricRoll? singleRoll;
  String? perMeterPrice;
  String? fabricDiscountRate;

  StylistFabricComboData({
    this.combinedRollList,
    this.singleRoll,
    this.perMeterPrice,
    this.fabricDiscountRate,
  });

  factory StylistFabricComboData.fromRawJson(String str) => StylistFabricComboData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistFabricComboData.fromJson(Map<String, dynamic> json) => StylistFabricComboData(
        combinedRollList: json["combinedRollList"] == null
            ? []
            : List<StylistCombinedRollList>.from(
                json["combinedRollList"]!.map((x) => StylistCombinedRollList.fromJson(x))),
        singleRoll: json["singleRoll"] == null ? null : StylistFabricRoll.fromJson(json["singleRoll"]),
        perMeterPrice: json["perMeterPrice"] == null ? null : json["perMeterPrice"].toString(),
        fabricDiscountRate: json["fabricDiscountRate"] == null ? null : json["fabricDiscountRate"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "combinedRollList":
            combinedRollList == null ? [] : List<dynamic>.from(combinedRollList!.map((x) => x.toJson())),
        "singleRoll": singleRoll?.toJson(),
        "perMeterPrice": perMeterPrice,
        "fabricDiscountRate": fabricDiscountRate,
      };
}

class StylistCombinedRollList {
  List<StylistSelectedRoll>? selectedRolls;
  String? priceBeforeDiscount;
  String? priceAfterDiscount;
  String? totalInMeters;

  StylistCombinedRollList({
    this.selectedRolls,
    this.priceBeforeDiscount,
    this.priceAfterDiscount,
    this.totalInMeters,
  });

  factory StylistCombinedRollList.fromRawJson(String str) => StylistCombinedRollList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistCombinedRollList.fromJson(Map<String, dynamic> json) => StylistCombinedRollList(
        selectedRolls: json["selectedRolls"] == null
            ? []
            : List<StylistSelectedRoll>.from(json["selectedRolls"]!.map((x) => StylistSelectedRoll.fromJson(x))),
        priceBeforeDiscount: json["priceBeforeDiscount"] == null ? null : json["priceBeforeDiscount"].toString(),
        priceAfterDiscount: json["priceAfterDiscount"] == null ? null : json["priceAfterDiscount"].toString(),
        totalInMeters: json["totalInMeters"] == null ? null : json["totalInMeters"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "selectedRolls": selectedRolls == null ? [] : List<dynamic>.from(selectedRolls!.map((x) => x.toJson())),
        "priceBeforeDiscount": priceBeforeDiscount,
        "priceAfterDiscount": priceAfterDiscount,
        "totalInMeters": totalInMeters,
      };
}

class StylistSelectedRoll {
  StylistFabricRoll? roll;

  StylistSelectedRoll({
    this.roll,
  });

  factory StylistSelectedRoll.fromRawJson(String str) => StylistSelectedRoll.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistSelectedRoll.fromJson(Map<String, dynamic> json) => StylistSelectedRoll(
        roll: json["roll"] == null ? null : StylistFabricRoll.fromJson(json["roll"]),
      );

  Map<String, dynamic> toJson() => {
        "roll": roll?.toJson(),
      };
}

class StylistFabricRoll {
  String? rollLength;
  String? rollIdentity;
  String? rackNumber;
  String? stockLocation;
  String? id;
  String? deductLength;
  String? perMeterPrice;
  String? unit;

  StylistFabricRoll({
    this.rollLength,
    this.rollIdentity,
    this.rackNumber,
    this.stockLocation,
    this.id,
    this.deductLength,
    this.perMeterPrice,
    this.unit,
  });

  factory StylistFabricRoll.fromRawJson(String str) => StylistFabricRoll.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistFabricRoll.fromJson(Map<String, dynamic> json) => StylistFabricRoll(
        rollLength: json["rollLength"] == null ? null : json["rollLength"].toString(),
        rollIdentity: json["rollIdentity"] == null ? null : json["rollIdentity"].toString(),
        rackNumber: json["rackNumber"] == null ? null : json["rackNumber"].toString(),
        stockLocation: json["stockLocation"],
        id: json["_id"],
        deductLength: json["deductLength"] == null ? null : json["deductLength"].toString(),
        perMeterPrice: json["perMeterPrice"] == null ? null : json["perMeterPrice"].toString(),
        unit: json['unit'],
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        "rackNumber": rackNumber,
        "stockLocation": stockLocation,
        "_id": id,
        "deductLength": deductLength,
        "perMeterPrice": perMeterPrice,
        "unit": unit,
      };
}
