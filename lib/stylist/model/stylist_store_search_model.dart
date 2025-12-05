import 'dart:convert';

import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';

class StylistStoreSearchResponse {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<StoreId>? stores;

  StylistStoreSearchResponse({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.stores,
  });

  factory StylistStoreSearchResponse.fromRawJson(String str) => StylistStoreSearchResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistStoreSearchResponse.fromJson(Map<String, dynamic> json) => StylistStoreSearchResponse(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null ? null : ShowingResults.fromJson(json["showingResults"]),
        stores: json["stores"] == null ? [] : List<StoreId>.from(json["stores"]!.map((x) => StoreId.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResults": showingResults?.toJson(),
        "stores": stores == null ? [] : List<dynamic>.from(stores!.map((x) => x.toJson())),
      };
}

class ShowingResults {
  int? from;
  int? to;

  ShowingResults({
    this.from,
    this.to,
  });

  factory ShowingResults.fromRawJson(String str) => ShowingResults.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResults.fromJson(Map<String, dynamic> json) => ShowingResults(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
