class AccessoryRemovalResponse {
  final bool? status;
  final String? message;
  final List<UpdatedAccessory>? updatedAccessories;

  AccessoryRemovalResponse({
    this.status,
    this.message,
    this.updatedAccessories,
  });

  factory AccessoryRemovalResponse.fromJson(Map<String, dynamic> json) {
    return AccessoryRemovalResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      updatedAccessories: json['updatedAccessories'] != null
          ? List<UpdatedAccessory>.from(
              json['updatedAccessories'].map(
                (x) => UpdatedAccessory.fromJson(x),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'updatedAccessories': updatedAccessories == null
            ? []
            : List<dynamic>.from(
                updatedAccessories!.map((x) => x.toJson()),
              ),
      };
}

class UpdatedAccessory {
  final String? gender;
  final String? accessoriesName;
  final String? accessoriesNumber;
  final String? accessoriesPrice;
  final String? readymadeAccessoriesImage;
  final int? quantity;
  final String? id;

  UpdatedAccessory({
    this.gender,
    this.accessoriesName,
    this.accessoriesNumber,
    this.accessoriesPrice,
    this.readymadeAccessoriesImage,
    this.quantity,
    this.id,
  });

  factory UpdatedAccessory.fromJson(Map<String, dynamic> json) {
    return UpdatedAccessory(
      gender: json['gender'] ?? '',
      accessoriesName: json['accessoriesName'] ?? '',
      accessoriesNumber: json['accessoriesNumber'] ?? '',
      accessoriesPrice: json['accessoriesPrice'] == null ? null : json['accessoriesPrice'].toString(),
      readymadeAccessoriesImage: json['ReadymadeAccessoriesImage'] ?? '',
      quantity: json['Quantity'] ?? 0,
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'gender': gender,
        'accessoriesName': accessoriesName,
        'accessoriesNumber': accessoriesNumber,
        'accessoriesPrice': accessoriesPrice,
        'ReadymadeAccessoriesImage': readymadeAccessoriesImage,
        'Quantity': quantity,
        '_id': id,
      };
}
