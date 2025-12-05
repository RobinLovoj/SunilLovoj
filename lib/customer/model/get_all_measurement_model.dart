import 'dart:convert';

class GetAllMeasurementModel {
    String? message;
    List<CustomerMeasurement>? customerMeasurements;

    GetAllMeasurementModel({
        this.message,
        this.customerMeasurements,
    });

    GetAllMeasurementModel copyWith({
        String? message,
        List<CustomerMeasurement>? customerMeasurements,
    }) => 
        GetAllMeasurementModel(
            message: message ?? this.message,
            customerMeasurements: customerMeasurements ?? this.customerMeasurements,
        );

    factory GetAllMeasurementModel.fromRawJson(String str) => GetAllMeasurementModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetAllMeasurementModel.fromJson(Map<String, dynamic> json) => GetAllMeasurementModel(
        message: json["message"],
        customerMeasurements: json["customerMeasurements"] == null ? [] : List<CustomerMeasurement>.from(json["customerMeasurements"]!.map((x) => CustomerMeasurement.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "customerMeasurements": customerMeasurements == null ? [] : List<dynamic>.from(customerMeasurements!.map((x) => x.toJson())),
    };
}

class CustomerMeasurement {
    String? id;
    String? storeId;
    String? customerId;
    List<CustomerMeasurementProduct>? products;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    CustomerMeasurement({
        this.id,
        this.storeId,
        this.customerId,
        this.products,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    CustomerMeasurement copyWith({
        String? id,
        String? storeId,
        String? customerId,
        List<CustomerMeasurementProduct>? products,
        DateTime? createdAt,
        DateTime? updatedAt,
        int? v,
    }) => 
        CustomerMeasurement(
            id: id ?? this.id,
            storeId: storeId ?? this.storeId,
            customerId: customerId ?? this.customerId,
            products: products ?? this.products,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            v: v ?? this.v,
        );

    factory CustomerMeasurement.fromRawJson(String str) => CustomerMeasurement.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CustomerMeasurement.fromJson(Map<String, dynamic> json) => CustomerMeasurement(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        products: json["products"] == null ? [] : List<CustomerMeasurementProduct>.from(json["products"]!.map((x) => CustomerMeasurementProduct.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}

class CustomerMeasurementProduct {
    String? productId;
    String? name;
    List<Mesurment>? mesurments;
    String? id;

    CustomerMeasurementProduct({
        this.productId,
        this.name,
        this.mesurments,
        this.id,
    });

    CustomerMeasurementProduct copyWith({
        String? productId,
        String? name,
        List<Mesurment>? mesurments,
        String? id,
    }) => 
        CustomerMeasurementProduct(
            productId: productId ?? this.productId,
            name: name ?? this.name,
            mesurments: mesurments ?? this.mesurments,
            id: id ?? this.id,
        );

    factory CustomerMeasurementProduct.fromRawJson(String str) => CustomerMeasurementProduct.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CustomerMeasurementProduct.fromJson(Map<String, dynamic> json) => CustomerMeasurementProduct(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null ? [] : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
    };
}

class Mesurment {
    String? mesurmentName;
    String? mesurmentNumber;
    String? mesurmentImage;
    String? customerOwnMeasurmentImage;
    String? size;
    String? alt1;
    String? alt2;
    String? id;

    Mesurment({
        this.mesurmentName,
        this.mesurmentNumber,
        this.mesurmentImage,
        this.customerOwnMeasurmentImage,
        this.size,
        this.alt1,
        this.alt2,
        this.id,
    });

    Mesurment copyWith({
        String? mesurmentName,
        String? mesurmentNumber,
        String? mesurmentImage,
        String? customerOwnMeasurmentImage,
        String? size,
        String? alt1,
        String? alt2,
        String? id,
    }) => 
        Mesurment(
            mesurmentName: mesurmentName ?? this.mesurmentName,
            mesurmentNumber: mesurmentNumber ?? this.mesurmentNumber,
            mesurmentImage: mesurmentImage ?? this.mesurmentImage,
            customerOwnMeasurmentImage: customerOwnMeasurmentImage ?? this.customerOwnMeasurmentImage,
            size: size ?? this.size,
            alt1: alt1 ?? this.alt1,
            alt2: alt2 ?? this.alt2,
            id: id ?? this.id,
        );

    factory Mesurment.fromRawJson(String str) => Mesurment.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "_id": id,
    };
}
