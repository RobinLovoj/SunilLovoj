import 'dart:convert';

class Expensescategory {
  String? name;
  String? Image;

  String? Date;
  String? Price;
  String? id;

  Expensescategory({
    this.name,
    this.Image,
    this.Date,
    this.Price,
    this.id,
  });

  factory Expensescategory.fromRawJson(String str) => Expensescategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Expensescategory.fromJson(Map<String, dynamic> json) => Expensescategory(
        name: json["name"],
        Image: json["Image"],
        Date: json["Date"],
        Price: json["Price"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "Image": Image,
        "Date": Date,
        "Price": Price,
        "_id": id,
      };
}
