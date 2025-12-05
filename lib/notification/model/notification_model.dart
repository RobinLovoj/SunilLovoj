import 'dart:convert';

class NotificationGetModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResult? showingResult;
  int? count;
  List<NotificationData>? notifications;

  NotificationGetModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.count,
    this.notifications,
  });

  factory NotificationGetModel.fromRawJson(String str) => NotificationGetModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationGetModel.fromJson(Map<String, dynamic> json) => NotificationGetModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"] != null ? int.parse(json["page"]) : 0,
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        notifications: json["notifications"] == null ? [] : List<NotificationData>.from(json["notifications"]!.map((x) => NotificationData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResult": showingResult?.toJson(),
        "count": count,
        "notifications": notifications == null ? [] : List<dynamic>.from(notifications!.map((x) => x.toJson())),
      };
}

class NotificationData {
  String? id;
  String? storeId;
  String? customerId;
  String? title;
  String? message;
  String? type;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  NotificationData({
    this.id,
    this.storeId,
    this.customerId,
    this.title,
    this.message,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory NotificationData.fromRawJson(String str) => NotificationData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationData.fromJson(Map<String, dynamic> json) => NotificationData(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        title: json["title"],
        message: json["message"],
        type: json["type"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "title": title,
        "message": message,
        "type": type,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ShowingResult {
  int? from;
  int? to;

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
