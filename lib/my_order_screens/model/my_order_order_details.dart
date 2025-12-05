import 'dart:convert';

class MyOrderOrderDetails {
  bool? success;
  String? message;
  List<dynamic>? customerDetails;

  MyOrderOrderDetails({
    this.success,
    this.message,
    this.customerDetails,
  });

  factory MyOrderOrderDetails.fromRawJson(String str) =>
      MyOrderOrderDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderOrderDetails.fromJson(Map<String, dynamic> json) =>
      MyOrderOrderDetails(
        success: json["success"],
        message: json["message"],
        customerDetails: json["customerDetails"] == null
            ? []
            : List<dynamic>.from(json["customerDetails"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "customerDetails": customerDetails == null
            ? []
            : List<dynamic>.from(customerDetails!.map((x) => x)),
      };
}
