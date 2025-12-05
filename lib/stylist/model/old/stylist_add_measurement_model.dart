import 'dart:convert';

class StylistAddMeasurementModel {
    String? storeId;
    String? customerId;
    String? orderNumber;
    List<Product>? products;

    StylistAddMeasurementModel({
        this.storeId,
        this.customerId,
        this.orderNumber,
        this.products,
    });

    factory StylistAddMeasurementModel.fromRawJson(String str) => StylistAddMeasurementModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory StylistAddMeasurementModel.fromJson(Map<String, dynamic> json) => StylistAddMeasurementModel(
        storeId: json["storeId"],
        customerId: json["customerId"],
        orderNumber:  json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "orderNumber": orderNumber,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    };
}

class Product {
    String? productId;
    String? name;
    List<AddMesurment>? mesurments;

    Product({
        this.productId,
        this.name,
        this.mesurments,
    });

    factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null ? [] : List<AddMesurment>.from(json["mesurments"]!.map((x) => AddMesurment.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
    };
}

class AddMesurment {
    String? mesurmentName;
    String? mesurmentNumber;
    String? mesurmentImage;
    String? size;
    String? alt1;
    String? alt2;
    String? customerOwnMeasurmentImage;

    AddMesurment({
        this.mesurmentName,
        this.mesurmentNumber,
        this.mesurmentImage,
        this.size,
        this.alt1,
        this.alt2,
        this.customerOwnMeasurmentImage,
    });

    factory AddMesurment.fromRawJson(String str) => AddMesurment.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AddMesurment.fromJson(Map<String, dynamic> json) => AddMesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
    );

    Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
    };
}
