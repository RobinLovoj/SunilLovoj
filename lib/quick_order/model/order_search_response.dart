import 'dart:convert';

class QuickOrderSearchOrderResult {
  bool? success;
  String? message;
  List<CustomerDetail>? customerDetails;

  QuickOrderSearchOrderResult({
    this.success,
    this.message,
    this.customerDetails,
  });

  factory QuickOrderSearchOrderResult.fromRawJson(String str) => QuickOrderSearchOrderResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSearchOrderResult.fromJson(Map<String, dynamic> json) => QuickOrderSearchOrderResult(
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
  List<ProductDatum>? productData;
  List<Datum>? measurementData;
  List<Datum>? specialInstructionData;
  List<ContrastDatum>? contrastData;
  List<ReadymadeProductDatum>? readymadeProductData;
  List<ReadymadeAccessoriesData>? readymadeAccessoriesData;
  QuickOrderStatus? quickOrderStatus;
  List<CustomerDatum>? customerData;

  CustomerDetail({
    this.id,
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
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<Datum>.from(json["measurementData"]!.map((x) => Datum.fromJson(x))),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<Datum>.from(json["specialInstructionData"]!.map((x) => Datum.fromJson(x))),
        contrastData: json["contrastData"] == null
            ? []
            : List<ContrastDatum>.from(json["contrastData"]!.map((x) => ContrastDatum.fromJson(x))),
        readymadeProductData: json["readymadeProductData"] == null
            ? []
            : List<ReadymadeProductDatum>.from(
                json["readymadeProductData"]!.map((x) => ReadymadeProductDatum.fromJson(x))),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<ReadymadeAccessoriesData>.from(
                json["readymadeAccessoriesData"]!.map((x) => ReadymadeAccessoriesData.fromJson(x))),
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "measurementData": measurementData == null ? [] : List<dynamic>.from(measurementData!.map((x) => x.toJson())),
        "specialInstructionData":
            specialInstructionData == null ? [] : List<dynamic>.from(specialInstructionData!.map((x) => x.toJson())),
        "contrastData": contrastData == null ? [] : List<dynamic>.from(contrastData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x.toJson())),
        "readymadeAccessoriesData": readymadeAccessoriesData == null
            ? []
            : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x.toJson())),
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
  List<PurpleCategory>? categories;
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
        categories: json["categories"] == null
            ? []
            : List<PurpleCategory>.from(json["categories"]!.map((x) => PurpleCategory.fromJson(x))),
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
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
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

class PurpleCategory {
  String? name;
  List<PurpleStyle>? styles;
  String? id;

  PurpleCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory PurpleCategory.fromRawJson(String str) => PurpleCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurpleCategory.fromJson(Map<String, dynamic> json) => PurpleCategory(
        name: json["name"],
        styles:
            json["styles"] == null ? [] : List<PurpleStyle>.from(json["styles"]!.map((x) => PurpleStyle.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class PurpleStyle {
  String? styleName;
  String? styleImage;
  String? styleFabricImage;
  String? stylePosition;
  String? id;

  PurpleStyle({
    this.styleName,
    this.styleImage,
    this.styleFabricImage,
    this.stylePosition,
    this.id,
  });

  factory PurpleStyle.fromRawJson(String str) => PurpleStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurpleStyle.fromJson(Map<String, dynamic> json) => PurpleStyle(
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        styleFabricImage: json["styleFabricImage"],
        stylePosition: json["stylePosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleImage": styleImage,
        "styleFabricImage": styleFabricImage,
        "stylePosition": stylePosition,
        "_id": id,
      };
}

class CustomerDatum {
  String? id;
  String? storeId;
  String? customerName;
  String? gender;
  String? dateOfBirth;
  String? country;
  String? phoneNumber;
  String? alternatePhoneNumber;
  String? email;
  String? customerFront;
  String? customerBack;
  String? customerSide;
  String? address;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  CustomerDatum({
    this.id,
    this.storeId,
    this.customerName,
    this.gender,
    this.dateOfBirth,
    this.country,
    this.phoneNumber,
    this.alternatePhoneNumber,
    this.email,
    this.customerFront,
    this.customerBack,
    this.customerSide,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty ? null : json["dateOfBirth"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        customerFront: json["customerFront"],
        customerBack: json["customerBack"],
        customerSide: json["customerSide"],
        address: json["address"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerName": customerName,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "country": country,
        "phoneNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
        "address": address,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Datum {
  List<MeasurementDatumProduct>? products;

  Datum({
    this.products,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  List<Mesurment>? mesurments;
  String? id;
  List<SpecialInstruction>? specialInstructions;

  MeasurementDatumProduct({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
    this.specialInstructions,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
  });

  factory MeasurementDatumProduct.fromRawJson(String str) => MeasurementDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementDatumProduct.fromJson(Map<String, dynamic> json) => MeasurementDatumProduct(
        productId: json["productId"],
        name: json["name"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : json['MeasurmentVoiceRecording'] is String
                ? [json['MeasurmentVoiceRecording']]
                : List<String>.from(json["MeasurmentVoiceRecording"]!.map((x) => x)),
        measurmentSizePreference: json['MeasurmentSizePreference'],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        'MeasurmentVoiceRecording':
            measurmentVoiceRecording == null ? [] : List<dynamic>.from(measurmentVoiceRecording!.map((x) => x)),
        'MeasurmentSizePreference': measurmentSizePreference,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
      };
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  dynamic customerOwnMeasurmentImage;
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

class SpecialInstruction {
  List<String>? instructionPhoto;
  List<String>? instructionNotes;
  List<String>? instructionVoice;
  List<String>? instructionHandNotes;
  String? id;

  SpecialInstruction({
    this.instructionPhoto,
    this.instructionNotes,
    this.instructionVoice,
    this.instructionHandNotes,
    this.id,
  });

  factory SpecialInstruction.fromRawJson(String str) => SpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstruction.fromJson(Map<String, dynamic> json) => SpecialInstruction(
        instructionPhoto:
            json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes:
            json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice:
            json["instructionVoice"] == null ? [] : List<String>.from(json["instructionVoice"]!.map((x) => x)),
        instructionHandNotes:
            json["instructionHandNotes"] == null ? [] : List<String>.from(json["instructionHandNotes"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "instructionPhoto": instructionPhoto == null ? [] : List<dynamic>.from(instructionPhoto!.map((x) => x)),
        "instructionNotes": instructionNotes == null ? [] : List<dynamic>.from(instructionNotes!.map((x) => x)),
        "instructionVoice": instructionVoice == null ? [] : List<dynamic>.from(instructionVoice!.map((x) => x)),
        "instructionHandNotes":
            instructionHandNotes == null ? [] : List<dynamic>.from(instructionHandNotes!.map((x) => x)),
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
  String? productNumber;
  List<FluffyCategory>? categories;
  String? fabricImage;
  String? customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  List<ProductImageUrl>? productImageUrl;
  String? id;

  ProductDatumProduct({
    this.name,
    this.productNumber,
    this.categories,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.productImageUrl,
    this.id,
  });

  factory ProductDatumProduct.fromRawJson(String str) => ProductDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatumProduct.fromJson(Map<String, dynamic> json) => ProductDatumProduct(
        name: json["name"],
        productNumber: json["productNumber"],
        categories: json["categories"] == null
            ? []
            : List<FluffyCategory>.from(json["categories"]!.map((x) => FluffyCategory.fromJson(x))),
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"].toString(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        productImageUrl: json["product_image_url"] == null
            ? []
            : List<ProductImageUrl>.from(json["product_image_url"]!.map((x) => ProductImageUrl.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "productNumber": productNumber,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        "_id": id,
      };
}

class FluffyCategory {
  String? name;
  List<FluffyStyle>? styles;
  String? id;

  FluffyCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory FluffyCategory.fromRawJson(String str) => FluffyCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FluffyCategory.fromJson(Map<String, dynamic> json) => FluffyCategory(
        name: json["name"],
        styles:
            json["styles"] == null ? [] : List<FluffyStyle>.from(json["styles"]!.map((x) => FluffyStyle.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class FluffyStyle {
  String? styleName;
  String? styleType;
  String? styleImage;
  String? id;

  FluffyStyle({
    this.styleName,
    this.styleType,
    this.styleImage,
    this.id,
  });

  factory FluffyStyle.fromRawJson(String str) => FluffyStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FluffyStyle.fromJson(Map<String, dynamic> json) => FluffyStyle(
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
  String? productID;
  String? readyMadeProductID;
  String? ProductAlterationID;
  String? readyMadeAccessoriesID;
  bool? status;
  String? markedStatus;

  QuickOrderStatus({
    this.storeId,
    this.productID,
    this.readyMadeProductID,
    this.ProductAlterationID,
    this.readyMadeAccessoriesID,
    this.orderNumber,
    this.status,
    this.markedStatus,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) => QuickOrderStatus(
        storeId: json["storeID"],
        productID: json['productID'],
        readyMadeProductID: json['readyMadeProductID'],
        ProductAlterationID: json['ProductAlterationID'],
        readyMadeAccessoriesID: json['readyMadeAccessoriesID'],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        status: json["status"],
        markedStatus: json["markedStatus"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "productID": productID,
        "readyMadeProductID": readyMadeProductID,
        "ProductAlterationID": ProductAlterationID,
        "readyMadeAccessoriesID": readyMadeAccessoriesID,
        "orderNumber": orderNumber,
        "status": status,
        "markedStatus": markedStatus,
      };
}

class ProductImageUrl {
  String? name;
  String? url;
  String? id;

  ProductImageUrl({
    this.name,
    this.url,
    this.id,
  });

  factory ProductImageUrl.fromRawJson(String str) => ProductImageUrl.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductImageUrl.fromJson(Map<String, dynamic> json) => ProductImageUrl(
        name: json["name"],
        url: json["url"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "url": url,
        "_id": id,
      };
}

class ReadymadeAccessoriesData {
  List<Accessory>? accessories;

  ReadymadeAccessoriesData({
    this.accessories,
  });

  factory ReadymadeAccessoriesData.fromRawJson(String str) => ReadymadeAccessoriesData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeAccessoriesData.fromJson(Map<String, dynamic> json) => ReadymadeAccessoriesData(
        accessories: json["accessories"] == null
            ? []
            : List<Accessory>.from(json["accessories"]!.map((x) => Accessory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "accessories": accessories == null ? [] : List<dynamic>.from(accessories!.map((x) => x)),
      };
}

class Accessory {
  String? gender;
  String? accessoriesName;
  String? accessoriesNumber;
  String? accessoriesImage;
  String? accessoriesPrice;
  int? quantity;
  String? id;

  Accessory({
    this.gender,
    this.accessoriesName,
    this.accessoriesNumber,
    this.accessoriesImage,
    this.accessoriesPrice,
    this.quantity,
    this.id,
  });

  factory Accessory.fromRawJson(String str) => Accessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Accessory.fromJson(Map<String, dynamic> json) => Accessory(
        gender: json["gender"],
        accessoriesName: json["accessoriesName"],
        accessoriesImage: json["ReadymadeAccessoriesImage"],
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"]?.toString(),
        quantity: json["Quantity"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "accessoriesName": accessoriesName,
        "ReadymadeAccessoriesImage": accessoriesImage,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "Quantity": quantity,
        "_id": id,
      };
}

class ReadymadeProductDatum {
  List<ReadymadeProductDatumProduct>? products;

  ReadymadeProductDatum({
    this.products,
  });

  factory ReadymadeProductDatum.fromRawJson(String str) => ReadymadeProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProductDatum.fromJson(Map<String, dynamic> json) => ReadymadeProductDatum(
        products: json["products"] == null
            ? []
            : List<ReadymadeProductDatumProduct>.from(
                json["products"]!.map((x) => ReadymadeProductDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class ReadymadeProductDatumProduct {
  String? gender;
  String? productName;
  String? productImage;
  String? productNumber;
  double? productPrice;
  Size? size;
  String? id;

  ReadymadeProductDatumProduct({
    this.gender,
    this.productName,
    this.productImage,
    this.productNumber,
    this.productPrice,
    this.size,
    this.id,
  });

  factory ReadymadeProductDatumProduct.fromRawJson(String str) =>
      ReadymadeProductDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProductDatumProduct.fromJson(Map<String, dynamic> json) => ReadymadeProductDatumProduct(
        gender: json["gender"],
        productName: json["productName"],
        productImage: json["ReadymadeProductImage"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"]?.toDouble(),
        size: json["Size"] == null ? null : Size.fromJson(json["Size"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productImage": productImage,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "Size": size?.toJson(),
        "_id": id,
      };
}

class Size {
  int? xxl;
  int? xxxl;
  int? xl;
  int? l;
  int? m;
  int? xs;
  int? s;
  String? id;

  Size({
    this.xxl,
    this.xxxl,
    this.xl,
    this.l,
    this.m,
    this.s,
    this.xs,
    this.id,
  });

  factory Size.fromRawJson(String str) => Size.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Size.fromJson(Map<String, dynamic> json) => Size(
        xxl: json["xxl"],
        xxxl: json["xxxl"],
        xl: json["xl"],
        l: json["l"],
        m: json["m"],
        s: json["s"],
        xs: json["xs"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "xxxl": xxxl,
        "xl": xl,
        "l": l,
        "m": m,
        "s": s,
        "xs": xs,
        "_id": id,
      };
}

class ReadyMadetProducts {
  String? gender;
  String? productName;
  String? productNumber;
  String? productImage;
  String? productPrice;
  Size? size;
  String? id;

  ReadyMadetProducts({
    this.gender,
    this.productName,
    this.productNumber,
    this.productImage,
    this.productPrice,
    this.size,
    this.id,
  });

  factory ReadyMadetProducts.fromRawJson(String str) => ReadyMadetProducts.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadetProducts.fromJson(Map<String, dynamic> json) => ReadyMadetProducts(
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        productImage: json["ReadymadeProductImage"],
        productPrice: json["productPrice"].toString(),
        size: json["Size"] == null ? null : Size.fromJson(json["Size"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "ReadymadeProductImage": productImage,
        "productPrice": productPrice,
        "Size": size?.toJson(),
        "_id": id,
      };
}
