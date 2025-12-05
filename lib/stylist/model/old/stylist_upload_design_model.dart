import 'dart:convert';

class UploadDesignResponseModel {
  final bool? success;
  final String? message;
  final int? totalCount;
  final int? page;
  final ShowingResult? showingResult;
  final int? count;
  final List<CustomdDesignDatum>? customdDesignData;

  UploadDesignResponseModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.count,
    this.customdDesignData,
  });

  factory UploadDesignResponseModel.fromRawJson(String str) => UploadDesignResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UploadDesignResponseModel.fromJson(Map<String, dynamic> json) => UploadDesignResponseModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        customdDesignData: json["CustomdDesignData"] == null ? [] : List<CustomdDesignDatum>.from(json["CustomdDesignData"]!.map((x) => CustomdDesignDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResult": showingResult?.toJson(),
        "count": count,
        "CustomdDesignData": customdDesignData == null ? [] : List<dynamic>.from(customdDesignData!.map((x) => x.toJson())),
      };
}

class CustomdDesignDatum {
  final String? id;
  final String? customerId;
  final String? customDesignId;
  final String? storeId;
  final String? storeName;
  final String? storeNumber;
  final dynamic storeType;
  final String? designerName;
  final String? designerNumber;
  final String? designerEmail;
  final String? gender;
  final String? userName;
  final String? mobileNumber;
  final String? useremail;
  final String? productCategory;
  final dynamic step;
  final List<UploadDesign>? uploadDesigns;
  final dynamic fabricChoice;
  final bool? fabricForDesigner;
  final dynamic fabricPreference;
  final String? shippingOrderLocation;
  final ShippingDetails? shippingDetails;
  final List<PlanPriceAndTime>? planPriceAndTime;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  CustomdDesignDatum({
    this.id,
    this.customerId,
    this.customDesignId,
    this.storeId,
    this.storeName,
    this.storeNumber,
    this.storeType,
    this.designerName,
    this.designerNumber,
    this.designerEmail,
    this.gender,
    this.userName,
    this.mobileNumber,
    this.useremail,
    this.productCategory,
    this.step,
    this.uploadDesigns,
    this.fabricChoice,
    this.fabricForDesigner,
    this.fabricPreference,
    this.shippingOrderLocation,
    this.shippingDetails,
    this.planPriceAndTime,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CustomdDesignDatum.fromRawJson(String str) => CustomdDesignDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomdDesignDatum.fromJson(Map<String, dynamic> json) => CustomdDesignDatum(
        id: json["_id"],
        customerId: json["customerId"],
        customDesignId: json["customDesignId"],
        storeId: json["storeID"],
        storeName: json["storeName"],
        storeNumber: json["storeNumber"],
        storeType: json["storeType"],
        designerName: json["DesignerName"],
        designerNumber: json["DesignerNumber"],
        designerEmail: json["DesignerEmail"],
        gender: json["gender"],
        userName: json["userName"],
        mobileNumber: json["mobileNumber"],
        useremail: json["useremail"],
        productCategory: json["productCategory"],
        step: json["step"],
        uploadDesigns: json["uploadDesigns"] == null ? [] : List<UploadDesign>.from(json["uploadDesigns"]!.map((x) => UploadDesign.fromJson(x))),
        fabricChoice: json["fabricChoice"],
        fabricForDesigner: json["fabricForDesigner"],
        fabricPreference: json["fabricPreference"],
        shippingOrderLocation: json["shippingOrderLocation"],
        shippingDetails: json["shippingDetails"] == null ? null : ShippingDetails.fromJson(json["shippingDetails"]),
        planPriceAndTime: json["PlanPriceAndTime"] == null ? [] : List<PlanPriceAndTime>.from(json["PlanPriceAndTime"]!.map((x) => PlanPriceAndTime.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "customerId": customerId,
        "customDesignId": customDesignId,
        "storeID": storeId,
        "storeName": storeName,
        "storeNumber": storeNumber,
        "storeType": storeType,
        "DesignerName": designerName,
        "DesignerNumber": designerNumber,
        "DesignerEmail": designerEmail,
        "gender": gender,
        "userName": userName,
        "mobileNumber": mobileNumber,
        "useremail": useremail,
        "productCategory": productCategory,
        "step": step,
        "uploadDesigns": uploadDesigns == null ? [] : List<dynamic>.from(uploadDesigns!.map((x) => x.toJson())),
        "fabricChoice": fabricChoice,
        "fabricForDesigner": fabricForDesigner,
        "fabricPreference": fabricPreference,
        "shippingOrderLocation": shippingOrderLocation,
        "shippingDetails": shippingDetails?.toJson(),
        "PlanPriceAndTime": planPriceAndTime == null ? [] : List<dynamic>.from(planPriceAndTime!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class PlanPriceAndTime {
  final String? pricename;
  final String? price;
  final String? timename;
  final String? time;
  final String? id;
  final String? name;

  PlanPriceAndTime({
    this.pricename,
    this.price,
    this.timename,
    this.time,
    this.id,
    this.name,
  });

  factory PlanPriceAndTime.fromRawJson(String str) => PlanPriceAndTime.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PlanPriceAndTime.fromJson(Map<String, dynamic> json) => PlanPriceAndTime(
        pricename: json["pricename"],
        price: json["price"],
        timename: json["timename"],
        time: json["time"],
        id: json["_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "pricename": pricename,
        "price": price,
        "timename": timename,
        "time": time,
        "_id": id,
        "name": name,
      };
}

class ShippingDetails {
  final String? name;
  final String? address;
  final dynamic appSecEtc;
  final dynamic postalCode;
  final String? city;
  final String? state;
  final String? country;

  ShippingDetails({
    this.name,
    this.address,
    this.appSecEtc,
    this.postalCode,
    this.city,
    this.state,
    this.country,
  });

  factory ShippingDetails.fromRawJson(String str) => ShippingDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShippingDetails.fromJson(Map<String, dynamic> json) => ShippingDetails(
        name: json["name"],
        address: json["address"],
        appSecEtc: json["app_sec_etc"],
        postalCode: json["postalCode"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "address": address,
        "app_sec_etc": appSecEtc,
        "postalCode": postalCode,
        "city": city,
        "state": state,
        "country": country,
      };
}

class UploadDesign {
  final List<String>? front;
  final List<String>? back;
  final List<String>? side;
  final List<dynamic>? others;
  final String? id;

  UploadDesign({
    this.front,
    this.back,
    this.side,
    this.others,
    this.id,
  });

  factory UploadDesign.fromRawJson(String str) => UploadDesign.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UploadDesign.fromJson(Map<String, dynamic> json) => UploadDesign(
        front: json["front"] == null ? [] : List<String>.from(json["front"]!.map((x) => x)),
        back: json["back"] == null ? [] : List<String>.from(json["back"]!.map((x) => x)),
        side: json["side"] == null ? [] : List<String>.from(json["side"]!.map((x) => x)),
        others: json["others"] == null ? [] : List<dynamic>.from(json["others"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "front": front == null ? [] : List<dynamic>.from(front!.map((x) => x)),
        "back": back == null ? [] : List<dynamic>.from(back!.map((x) => x)),
        "side": side == null ? [] : List<dynamic>.from(side!.map((x) => x)),
        "others": others == null ? [] : List<dynamic>.from(others!.map((x) => x)),
        "_id": id,
      };
}

class ShowingResult {
  final int? from;
  final int? to;

  ShowingResult({
    this.from,
    this.to,
  });

  factory ShowingResult.fromRawJson(String str) => ShowingResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
