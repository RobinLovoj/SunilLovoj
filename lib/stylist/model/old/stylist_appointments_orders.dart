import 'dart:convert';

class StylistAppointmentsOrders {
  bool? success;
  String? message;
  List<CustomerDetail>? customerDetails;

  StylistAppointmentsOrders({
    this.success,
    this.message,
    this.customerDetails,
  });

  factory StylistAppointmentsOrders.fromRawJson(String str) => StylistAppointmentsOrders.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistAppointmentsOrders.fromJson(Map<String, dynamic> json) => StylistAppointmentsOrders(
        success: json["success"],
        message: json["message"],
        customerDetails: json["customerDetails"] == null
            ? []
            : List<CustomerDetail>.from(json["customerDetails"]!.map((x) => CustomerDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "customerDetails": customerDetails == null ? [] : List<dynamic>.from(customerDetails!.map((x) => x.toJson())),
      };
}

class CustomerDetail {
  String? id;
  DateTime? createdAt;
  List<ProductDatum>? productData;
  List<MeasurementDatum>? measurementData;
  List<dynamic>? specialInstructionData;
  List<ContrastDatum>? contrastData;
  List<dynamic>? readymadeProductData;
  List<dynamic>? readymadeAccessoriesData;
  QuickOrderStatus? quickOrderStatus;
  List<CustomerDatum>? customerData;

  CustomerDetail({
    this.id,
    this.createdAt,
    this.productData,
    this.measurementData,
    this.specialInstructionData,
    this.contrastData,
    this.readymadeProductData,
    this.readymadeAccessoriesData,
    this.quickOrderStatus,
    this.customerData,
  });

  factory CustomerDetail.fromRawJson(String str) => CustomerDetail.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDetail.fromJson(Map<String, dynamic> json) => CustomerDetail(
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<MeasurementDatum>.from(json["measurementData"]!.map((x) => MeasurementDatum.fromJson(x))),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<dynamic>.from(json["specialInstructionData"]!.map((x) => x)),
        contrastData: json["contrastData"] == null
            ? []
            : List<ContrastDatum>.from(json["contrastData"]!.map((x) => ContrastDatum.fromJson(x))),
        readymadeProductData:
            json["readymadeProductData"] == null ? [] : List<dynamic>.from(json["readymadeProductData"]!.map((x) => x)),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<dynamic>.from(json["readymadeAccessoriesData"]!.map((x) => x)),
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "measurementData": measurementData == null ? [] : List<dynamic>.from(measurementData!.map((x) => x.toJson())),
        "specialInstructionData":
            specialInstructionData == null ? [] : List<dynamic>.from(specialInstructionData!.map((x) => x)),
        "contrastData": contrastData == null ? [] : List<dynamic>.from(contrastData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x)),
        "readymadeAccessoriesData":
            readymadeAccessoriesData == null ? [] : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x)),
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
      };
}

class ContrastDatum {
  List<ContrastDatumProduct>? products;

  ContrastDatum({
    this.products,
  });

  factory ContrastDatum.fromRawJson(String str) => ContrastDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastDatum.fromJson(Map<String, dynamic> json) => ContrastDatum(
        products: json["products"] == null
            ? []
            : List<ContrastDatumProduct>.from(json["products"]!.map((x) => ContrastDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class ContrastDatumProduct {
  String? productId;
  String? name;
  List<dynamic>? categories;
  String? defaultButton;
  String? customButton;
  bool? defaultButtonContrast;
  bool? allContrast;
  bool? onlyCuffsContrast;
  String? buttonHoles;
  String? buttonThreads;
  String? embroideryText;
  String? embroideryFonts;
  String? embroideryThreadColor;
  String? embroideryThreadPosition;
  String? id;

  ContrastDatumProduct({
    this.productId,
    this.name,
    this.categories,
    this.defaultButton,
    this.customButton,
    this.defaultButtonContrast,
    this.allContrast,
    this.onlyCuffsContrast,
    this.buttonHoles,
    this.buttonThreads,
    this.embroideryText,
    this.embroideryFonts,
    this.embroideryThreadColor,
    this.embroideryThreadPosition,
    this.id,
  });

  factory ContrastDatumProduct.fromRawJson(String str) => ContrastDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastDatumProduct.fromJson(Map<String, dynamic> json) => ContrastDatumProduct(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null ? [] : List<dynamic>.from(json["categories"]!.map((x) => x)),
        defaultButton: json["DefaultButton"] == null ? null : json["DefaultButton"].toString(),
        customButton: json["customButton"],
        defaultButtonContrast: json["DefaultButtonContrast"],
        allContrast: json["AllContrast"],
        onlyCuffsContrast: json["OnlyCuffsContrast"],
        buttonHoles: json["buttonHoles"],
        buttonThreads: json["buttonThreads"],
        embroideryText: json["embroideryText"],
        embroideryFonts: json["embroideryFonts"],
        embroideryThreadColor: json["embroideryThreadColor"],
        embroideryThreadPosition: json["embroideryThreadPosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        "DefaultButton": defaultButton,
        "customButton": customButton,
        "DefaultButtonContrast": defaultButtonContrast,
        "AllContrast": allContrast,
        "OnlyCuffsContrast": onlyCuffsContrast,
        "buttonHoles": buttonHoles,
        "buttonThreads": buttonThreads,
        "embroideryText": embroideryText,
        "embroideryFonts": embroideryFonts,
        "embroideryThreadColor": embroideryThreadColor,
        "embroideryThreadPosition": embroideryThreadPosition,
        "_id": id,
      };
}

class CustomerDatum {
  String? id;
  String? email;
  String? socialId;
  String? type;
  String? name;
  String? role;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  CustomerDatum({
    this.id,
    this.email,
    this.socialId,
    this.type,
    this.name,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        id: json["_id"],
        email: json["email"],
        socialId: json["socialId"],
        type: json["type"],
        name: json["name"],
        role: json["role"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "socialId": socialId,
        "type": type,
        "name": name,
        "role": role,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class MeasurementDatum {
  List<MeasurementDatumProduct>? products;

  MeasurementDatum({
    this.products,
  });

  factory MeasurementDatum.fromRawJson(String str) => MeasurementDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementDatum.fromJson(Map<String, dynamic> json) => MeasurementDatum(
        products: json["products"] == null
            ? []
            : List<MeasurementDatumProduct>.from(json["products"]!.map((x) => MeasurementDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class MeasurementDatumProduct {
  String? productId;
  String? name;
  List<Mesurment>? mesurments;
  String? id;

  MeasurementDatumProduct({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
  });

  factory MeasurementDatumProduct.fromRawJson(String str) => MeasurementDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementDatumProduct.fromJson(Map<String, dynamic> json) => MeasurementDatumProduct(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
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

class ProductDatum {
  List<ProductDatumProduct>? product;

  ProductDatum({
    this.product,
  });

  factory ProductDatum.fromRawJson(String str) => ProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        product: json["product"] == null
            ? []
            : List<ProductDatumProduct>.from(json["product"]!.map((x) => ProductDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
      };
}

class ProductDatumProduct {
  String? name;
  List<Category>? categories;
  String? fabricImage;
  String? fabricName;
  String? fabricMaterial;
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? perMeterPrice;
  String? id;

  ProductDatumProduct({
    this.name,
    this.categories,
    this.fabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.perMeterPrice,
    this.id,
  });

  factory ProductDatumProduct.fromRawJson(String str) => ProductDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatumProduct.fromJson(Map<String, dynamic> json) => ProductDatumProduct(
        name: json["name"],
        categories:
            json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        fabricImage: json["fabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"]?.toDouble(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        perMeterPrice: json["perMeterPrice"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "perMeterPrice": perMeterPrice,
        "_id": id,
      };
}

class Category {
  String? name;
  List<Style>? styles;
  String? id;

  Category({
    this.name,
    this.styles,
    this.id,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Style {
  String? styleName;
  String? styleType;
  String? styleImage;
  String? id;

  Style({
    this.styleName,
    this.styleType,
    this.styleImage,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        styleName: json["styleName"],
        styleType: json["styleType"],
        styleImage: json["styleImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleType": styleType,
        "styleImage": styleImage,
        "_id": id,
      };
}

class QuickOrderStatus {
  String? storeId;
  String? orderNumber;
  bool? status;

  QuickOrderStatus({
    this.storeId,
    this.orderNumber,
    this.status,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) => QuickOrderStatus(
        storeId: json["storeID"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "orderNumber": orderNumber,
        "status": status,
      };
}
