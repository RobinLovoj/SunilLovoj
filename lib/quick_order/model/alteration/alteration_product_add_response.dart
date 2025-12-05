

class AlterationProductCategory {
  List<String> frontImages;
  List<String> backImages;
  String? productName;
  String? id;

  AlterationProductCategory({
    required this.frontImages,
    required this.backImages,
    this.productName,
    this.id,
  });

  // factory AlterationProductCategory.fromRawJson(String str) => AlterationProductCategory.fromJson(json.decode(str));

  // String toRawJson() => json.encode(toJson());

  // factory AlterationProductCategory.fromJson(Map<String, dynamic> json) => AlterationProductCategory(
  //       frontImage: json["frontImage"],
  //       backImage: json["backImage"],
  //       productName: json["productName"],
  //       id: json["_id"],
  //     );

  // Map<String, dynamic> toJson() => {
  //       "frontImage": frontImage,
  //       "backImage": backImage,
  //       "productName": productName,
  //       "_id": id,
  //     };
}
