import 'dart:convert';

class Alteration {
  List<String>? front;
  List<String>? back;
  List<String>? side;
  List<String>? others;
  String? productName;

  Alteration(
      {this.front,
      this.back,
      // this.side,
      this.others,
      this.productName});

  factory Alteration.fromRawJson(String str) => Alteration.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Alteration.fromJson(Map<String, dynamic> json) => Alteration(
        front: json["front"] == null ? [] : List<String>.from(json["front"]!.map((x) => x)),
        back: json["back"] == null ? [] : List<String>.from(json["back"]!.map((x) => x)),
        // side: json["side"] == null ? [] : List<String>.from(json["side"]!.map((x) => x)),
        others: json["others"] == null ? [] : List<String>.from(json["others"]!.map((x) => x)),
        productName: json["productName"],
      );

  Map<String, dynamic> toJson() => {
        "front": front == null ? [] : List<dynamic>.from(front!.map((x) => x)),
        "back": back == null ? [] : List<dynamic>.from(back!.map((x) => x)),
        // "side": side == null ? [] : List<dynamic>.from(side!.map((x) => x)),
        "others": others == null ? [] : List<dynamic>.from(others!.map((x) => x)),
        "productName": productName,
      };
}
