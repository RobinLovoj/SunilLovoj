import 'dart:convert';

class ReadyMadeAccessoriesRequestModel {
  String? customerId;
  List<SaveAccessory>? accessories;

  ReadyMadeAccessoriesRequestModel({
    this.customerId,
    this.accessories,
  });

  factory ReadyMadeAccessoriesRequestModel.fromRawJson(String str) =>
      ReadyMadeAccessoriesRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeAccessoriesRequestModel.fromJson(
          Map<String, dynamic> json) =>
      ReadyMadeAccessoriesRequestModel(
        customerId: json["customerId"],
        accessories: json["accessories"] == null
            ? []
            : List<SaveAccessory>.from(
                json["accessories"]!.map((x) => SaveAccessory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "accessories": accessories == null
            ? []
            : List<dynamic>.from(accessories!.map((x) => x.toJson())),
      };
}

class SaveAccessory {
  String? gender;
  String? accessoriesName;
  String? readymadeAccessoriesImage;
  String? accessoriesNumber;
  String? accessoriesPrice;
  String? quantity;

  SaveAccessory({
    this.gender,
    this.accessoriesName,
    this.readymadeAccessoriesImage,
    this.accessoriesNumber,
    this.accessoriesPrice,
    this.quantity,
  });

  factory SaveAccessory.fromRawJson(String str) =>
      SaveAccessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaveAccessory.fromJson(Map<String, dynamic> json) => SaveAccessory(
        gender: json["gender"],
        accessoriesName: json["accessoriesName"],
        readymadeAccessoriesImage: json["ReadymadeAccessoriesImage"],
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"],
        quantity: json["Quantity"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "accessoriesName": accessoriesName,
        "ReadymadeAccessoriesImage": readymadeAccessoriesImage,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "Quantity": quantity,
      };
}
