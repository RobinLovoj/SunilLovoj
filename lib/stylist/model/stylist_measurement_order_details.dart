import 'dart:convert';

class StylistMeasurementOrderDetails {
  String? message;
  List<StylistMeasurementCart>? cart;

  StylistMeasurementOrderDetails({
    this.message,
    this.cart,
  });

  factory StylistMeasurementOrderDetails.fromRawJson(String str) =>
      StylistMeasurementOrderDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistMeasurementOrderDetails.fromJson(Map<String, dynamic> json) => StylistMeasurementOrderDetails(
        message: json["message"],
        cart: json["cart"] == null
            ? []
            : List<StylistMeasurementCart>.from(json["cart"].map((x) => StylistMeasurementCart.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "cart": cart == null ? [] : List<dynamic>.from(cart!.map((x) => x.toJson())),
      };
}

class StylistMeasurementCart {
  Product? product;
  List<Style>? styles;
  List<StylistContrast>? contrasts;
  List<StylistSpecialInstruction>? specialInstructions;
  List<StylistMeasurement>? measurement;

  dynamic totalAmount;

  StylistMeasurementCart({
    this.product,
    this.styles,
    this.contrasts,
    this.totalAmount,
    this.specialInstructions,
    this.measurement,
  });

  factory StylistMeasurementCart.fromRawJson(String str) => StylistMeasurementCart.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistMeasurementCart.fromJson(Map<String, dynamic> json) => StylistMeasurementCart(
        product: json["product"] == null ? null : Product.fromJson(json["product"]),
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"].map((x) => Style.fromJson(x))),
        contrasts: json["contrasts"] == null
            ? []
            : List<StylistContrast>.from(json["contrasts"].map((x) => StylistContrast.fromJson(x))),
        totalAmount: json["total_amount"],
        specialInstructions: json["special_instruction"] == null
            ? []
            : List<StylistSpecialInstruction>.from(
                json["special_instruction"]!.map((x) => StylistSpecialInstruction.fromJson(x))),
        measurement: json["measurement"] == null
            ? []
            : List<StylistMeasurement>.from(json["measurement"]!.map((x) => StylistMeasurement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "contrasts": contrasts == null ? [] : List<dynamic>.from(contrasts!.map((x) => x.toJson())),
        "total_amount": totalAmount,
        "special_instruction":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
        "measurement": measurement == null ? [] : List<dynamic>.from(measurement!.map((x) => x.toJson())),
      };
}

class StylistMeasurement {
  String? id;
  String? productId;
  String? type;
  String? value;
  String? unit;
  String? imageUrl;
  String? alt1;
  String? alt2;
  String? context;
  int? v;
  String? createdAt;
  String? updatedAt;

  StylistMeasurement({
    this.id,
    this.productId,
    this.type,
    this.value,
    this.unit,
    this.imageUrl,
    this.alt1,
    this.alt2,
    this.context,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  factory StylistMeasurement.fromRawJson(String str) => StylistMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistMeasurement.fromJson(Map<String, dynamic> json) => StylistMeasurement(
        id: json["_id"],
        productId: json["product_id"],
        type: json["type"],
        value: json["value"],
        unit: json["unit"],
        imageUrl: json["image_url"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        context: json["context"],
        v: json["__v"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "product_id": productId,
        "type": type,
        "value": value,
        "unit": unit,
        "image_url": imageUrl,
        "alt1": alt1,
        "alt2": alt2,
        "context": context,
        "__v": v,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}

class StylistSpecialInstruction {
  String? id;
  String? productId;
  String? name;
  List<String>? photo;
  List<String>? notes;
  List<String>? voice;
  List<String>? handNotes;
  int? v;
  String? createdAt;
  String? updatedAt;

  StylistSpecialInstruction({
    this.id,
    this.productId,
    this.name,
    this.photo,
    this.notes,
    this.voice,
    this.handNotes,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  factory StylistSpecialInstruction.fromRawJson(String str) => StylistSpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistSpecialInstruction.fromJson(Map<String, dynamic> json) => StylistSpecialInstruction(
        id: json["_id"],
        productId: json["product_id"],
        name: json["name"],
        photo: json["photo"] == null ? [] : List<String>.from(json["photo"]!.map((x) => x)),
        notes: json["notes"] == null ? [] : List<String>.from(json["notes"]!.map((x) => x)),
        voice: json["voice"] == null ? [] : List<String>.from(json["voice"]!.map((x) => x)),
        handNotes: json["hand_notes"] == null ? [] : List<String>.from(json["hand_notes"]!.map((x) => x)),
        v: json["__v"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "product_id": productId,
        "name": name,
        "photo": photo == null ? [] : List<dynamic>.from(photo!.map((x) => x)),
        "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x)),
        "voice": voice == null ? [] : List<dynamic>.from(voice!.map((x) => x)),
        "hand_notes": handNotes == null ? [] : List<dynamic>.from(handNotes!.map((x) => x)),
        "__v": v,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}

class StylistContrast {
  String? id;
  String? name;
  String? type;
  String? price;
  String? currency;
  String? productId;
  String? imageUrl;
  String? fabricImageUrl;
  ContrastFabricId? fabricId;
  String? contrastType;
  int? v;
  String? colorCode;

  StylistContrast({
    this.id,
    this.name,
    this.type,
    this.price,
    this.currency,
    this.productId,
    this.imageUrl,
    this.fabricImageUrl,
    this.fabricId,
    this.contrastType,
    this.v,
    this.colorCode,
  });

  factory StylistContrast.fromRawJson(String str) => StylistContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistContrast.fromJson(Map<String, dynamic> json) => StylistContrast(
        id: json["_id"],
        name: json["name"],
        type: json["type"],
        price: json["price"] == null ? null : json["price"].toString(),
        currency: json["currency"],
        productId: json["product_id"],
        imageUrl: json["image_url"],
        fabricImageUrl: json["fabric_image_url"],
        fabricId: json["fabric_id"] == null ? null : ContrastFabricId.fromJson(json["fabric_id"]),
        contrastType: json["contrast_type"],
        v: json["__v"],
        colorCode: json["color_code"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "type": type,
        "price": price,
        "currency": currency,
        "product_id": productId,
        "image_url": imageUrl,
        "fabric_image_url": fabricImageUrl,
        "fabric_id": fabricId?.toJson(),
        "contrast_type": contrastType,
        "__v": v,
        "color_code": colorCode,
      };
}

class ContrastFabricId {
  String? id;

  ContrastFabricId({
    this.id,
  });

  factory ContrastFabricId.fromRawJson(String str) => ContrastFabricId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastFabricId.fromJson(Map<String, dynamic> json) => ContrastFabricId(
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
      };
}

class Product {
  String? id;
  ProductFabricId? fabricId;
  String? price;
  String? category;
  String? gender;
  String? type;
  StoreId? storeId;
  String? fabricImage;
  String? customerOwnFabricImage;
  String? fabricQuantity;
  String? fabricName;
  String? fabricMaterial;
  String? quantityType;
  String? fabDashNumber;
  String? customNumber;
  ProductCategoryId? categoryId;
  List<ProductImageUrl>? productImageUrl;
  String? unit;

  Product({
    this.id,
    this.fabricId,
    this.price,
    this.category,
    this.gender,
    this.fabDashNumber,
    this.customNumber,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricMaterial,
    this.fabricName,
    this.quantityType,
    this.type,
    this.storeId,
    this.categoryId,
    this.productImageUrl,
    this.fabricQuantity,
    this.unit,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["_id"],
        fabricId: json["fabric_data"] == null ? null : ProductFabricId.fromJson(json["fabric_data"]),
        price: json["price"] == null ? null : json["price"].toString(),
        category: json["category"],
        gender: json["gender"],
        fabDashNumber: json['fabDashNumber'],
        customNumber: json['customNumber'],
        fabricImage: json['fabricImage'],
        customerOwnFabricImage: json['customerOwnFabricImage'],
        fabricMaterial: json['fabricMaterial'],
        fabricName: json['fabricName'],
        type: json["type"],
        storeId: json["store_data"] == null ? null : StoreId.fromJson(json["store_data"]),
        categoryId: json["category_id"] == null ? null : ProductCategoryId.fromJson(json['category_id']),
        productImageUrl: json["product_image_url"] == null
            ? []
            : List<ProductImageUrl>.from(json["product_image_url"]!.map((x) => ProductImageUrl.fromJson(x))),
        fabricQuantity: json["fabricQuantity"] == null ? null : json["fabricQuantity"].toString(),
        quantityType: json['quantityType'],
        unit: json["unit"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabric_data": fabricId?.toJson(),
        "price": price,
        "category": category,
        "gender": gender,
        "fabDashNumber": fabDashNumber,
        "customNumber": customNumber,
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "type": type,
        "store_data": storeId?.toJson(),
        "category_id": categoryId?.toJson(),
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "unit": unit,
      };
}

class ProductFabricId {
  String? id;
  String? storeId;
  String? fabNumber;
  String? fabDashNumber;
  String? fabName;
  String? fabImage;
  dynamic fabImageOptional1;
  dynamic fabImageOptional2;
  dynamic fabImageOptional3;
  int? tilex;
  int? tiley;
  String? contrast;
  String? brightness;
  int? rotation;
  bool? glossy;
  String? storeNumber;
  String? shopType;
  String? hascode;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricComposition;
  List<String>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricType;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  dynamic fabricQuantity;
  List<String>? fabricGsm;
  String? totalRollsLength;
  String? perMeterPrice;
  String? fabricDiscount;
  List<RollInfo>? rollInfo;
  String? fabDescription;
  String? createdBy;
  String? createdAt;
  String? updatedAt;
  int? v;
  String? qrCodeUrl;

  ProductFabricId({
    this.id,
    this.storeId,
    this.fabNumber,
    this.fabDashNumber,
    this.fabName,
    this.fabImage,
    this.fabImageOptional1,
    this.fabImageOptional2,
    this.fabImageOptional3,
    this.tilex,
    this.tiley,
    this.contrast,
    this.brightness,
    this.rotation,
    this.glossy,
    this.storeNumber,
    this.shopType,
    this.hascode,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricComposition,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricQuantity,
    this.fabricGsm,
    this.totalRollsLength,
    this.perMeterPrice,
    this.fabricDiscount,
    this.rollInfo,
    this.fabDescription,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.qrCodeUrl,
  });

  factory ProductFabricId.fromRawJson(String str) => ProductFabricId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductFabricId.fromJson(Map<String, dynamic> json) => ProductFabricId(
        id: json["_id"],
        storeId: json["storeId"],
        fabNumber: json["fabNumber"],
        fabDashNumber: json["fabDashNumber"],
        fabName: json["fabName"],
        fabImage: json["fabImage"],
        fabImageOptional1: json["fabImageOptional1"],
        fabImageOptional2: json["fabImageOptional2"],
        fabImageOptional3: json["fabImageOptional3"],
        tilex: json["tilex"],
        tiley: json["tiley"],
        contrast: json["contrast"] == null ? null : json["contrast"].toString(),
        brightness: json["brightness"] == null ? null : json["brightness"].toString(),
        rotation: json["rotation"],
        glossy: json["glossy"],
        storeNumber: json["storeNumber"],
        shopType: json["shopType"],
        hascode: json["hascode"],
        fabricCategory: json["fabricCategory"] == null ? [] : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null ? [] : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null ? [] : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricComposition:
            json["fabricComposition"] == null ? [] : List<String>.from(json["fabricComposition"]!.map((x) => x)),
        fabricSubCategory:
            json["fabricSubCategory"] == null ? [] : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null ? [] : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null ? [] : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        fabricType: json["fabricType"] == null ? [] : List<String>.from(json["fabricType"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null
            ? []
            : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null ? [] : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        fabricQuantity: json["fabricQuantity"],
        fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        totalRollsLength: json["totalRollsLength"] == null ? null : json["totalRollsLength"].toString(),
        perMeterPrice: json["perMeterPrice"] == null ? null : json["perMeterPrice"].toString(),
        fabricDiscount: json["fabricDiscount"] == null ? null : json["fabricDiscount"].toString(),
        rollInfo:
            json["rollInfo"] == null ? [] : List<RollInfo>.from(json["rollInfo"]!.map((x) => RollInfo.fromJson(x))),
        fabDescription: json["fabDescription"],
        createdBy: json["createdBy"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        qrCodeUrl: json["qrCodeURL"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "fabNumber": fabNumber,
        "fabDashNumber": fabDashNumber,
        "fabName": fabName,
        "fabImage": fabImage,
        "fabImageOptional1": fabImageOptional1,
        "fabImageOptional2": fabImageOptional2,
        "fabImageOptional3": fabImageOptional3,
        "tilex": tilex,
        "tiley": tiley,
        "contrast": contrast,
        "brightness": brightness,
        "rotation": rotation,
        "glossy": glossy,
        "storeNumber": storeNumber,
        "shopType": shopType,
        "hascode": hascode,
        "fabricCategory": fabricCategory == null ? [] : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null ? [] : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null ? [] : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricComposition": fabricComposition == null ? [] : List<dynamic>.from(fabricComposition!.map((x) => x)),
        "fabricSubCategory": fabricSubCategory == null ? [] : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null ? [] : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricPattern": fabricPattern == null ? [] : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabricType": fabricType == null ? [] : List<dynamic>.from(fabricType!.map((x) => x)),
        "fabricCharacteristics":
            fabricCharacteristics == null ? [] : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null ? [] : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricQuantity": fabricQuantity,
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "totalRollsLength": totalRollsLength,
        "perMeterPrice": perMeterPrice,
        "fabricDiscount": fabricDiscount,
        "rollInfo": rollInfo == null ? [] : List<dynamic>.from(rollInfo!.map((x) => x.toJson())),
        "fabDescription": fabDescription,
        "createdBy": createdBy,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "qrCodeURL": qrCodeUrl,
      };
}

class RollInfo {
  String? rollLength;
  String? rollIdentity;
  String? rackNumber;
  String? stockLocation;
  String? warehouse_location;
  String? unit;
  String? id;

  RollInfo({
    this.rollLength,
    this.rollIdentity,
    this.rackNumber,
    this.stockLocation,
    this.warehouse_location,
    this.unit,
    this.id,
  });

  factory RollInfo.fromRawJson(String str) => RollInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RollInfo.fromJson(Map<String, dynamic> json) => RollInfo(
        rollLength: json["rollLength"] == null ? null : json["rollLength"].toString(),
        rollIdentity: json["rollIdentity"],
        rackNumber: json["rackNumber"],
        stockLocation: json["stockLocation"],
        warehouse_location: json["warehouse_location"],
        unit: json["unit"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        "rackNumber": rackNumber,
        "stockLocation": stockLocation,
        "warehouse_location": warehouse_location,
        "unit": unit,
        "_id": id,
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

class StoreId {
  String? id;
  String? storeNumber;
  String? email;
  String? mobileNumber;
  String? name;
  bool? flag;
  String? totalLike;
  String? averageRating;
  String? totalReviews;
  List<int>? notAssociated;
  List<int>? associated;
  String? storeType;
  String? storeHeading;
  String? storeDescription;
  String? storeImage;
  String? delivery;
  String? createdAt;
  String? updatedAt;
  String? v;
  bool? personalProfileStatus;
  bool? businessProfileStatus;
  String? experience;
  bool? superAdminPermission;
  String? location;
  String? profession;
  bool? websitePermission;
  bool? fabricStatus;
  List<String>? makingProductList;
  bool? measurmentStatus;
  bool? productStatus;
  bool? profileFactoryStatus;
  bool? profilePhotoStatus;
  bool? profileSignatureStatus;
  List<String>? specialist;
  String? storeSignature;
  String? shopName;
  String? storeAddress;
  bool? activestatus;

  StoreId({
    this.id,
    this.storeNumber,
    this.email,
    this.mobileNumber,
    this.name,
    this.flag,
    this.totalLike,
    this.averageRating,
    this.totalReviews,
    this.notAssociated,
    this.associated,
    this.storeType,
    this.storeHeading,
    this.storeDescription,
    this.storeImage,
    this.delivery,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.personalProfileStatus,
    this.businessProfileStatus,
    this.experience,
    this.superAdminPermission,
    this.location,
    this.profession,
    this.websitePermission,
    this.fabricStatus,
    this.makingProductList,
    this.measurmentStatus,
    this.productStatus,
    this.profileFactoryStatus,
    this.profilePhotoStatus,
    this.profileSignatureStatus,
    this.specialist,
    this.storeSignature,
    this.shopName,
    this.storeAddress,
    this.activestatus,
  });

  factory StoreId.fromRawJson(String str) => StoreId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StoreId.fromJson(Map<String, dynamic> json) => StoreId(
        id: json["_id"],
        storeNumber: json["storeNumber"],
        email: json["email"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        flag: json["flag"],
        totalLike: json["totalLike"].toString(),
        averageRating: json["averageRating"],
        totalReviews: json["totalReviews"].toString(),
        notAssociated: json["notAssociated"] == null ? [] : List<int>.from(json["notAssociated"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<int>.from(json["Associated"]!.map((x) => x)),
        storeType: json["storeType"],
        storeHeading: json["storeHeading"],
        storeDescription: json["storeDescription"],
        storeImage: json["storeImage"],
        delivery: json["delivery"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"].toString(),
        personalProfileStatus: json["personalProfileStatus"],
        businessProfileStatus: json["businessProfileStatus"],
        experience: json["experience"].toString(),
        superAdminPermission: json["superAdminPermission"],
        location: json["location"],
        profession: json["profession"],
        websitePermission: json["websitePermission"],
        fabricStatus: json["fabricStatus"],
        makingProductList:
            json["makingProductList"] == null ? [] : List<String>.from(json["makingProductList"]!.map((x) => x)),
        measurmentStatus: json["measurmentStatus"],
        productStatus: json["productStatus"],
        profileFactoryStatus: json["profileFactoryStatus"],
        profilePhotoStatus: json["profilePhotoStatus"],
        profileSignatureStatus: json["profileSignatureStatus"],
        specialist: json["specialist"] == null ? [] : List<String>.from(json["specialist"]!.map((x) => x)),
        storeSignature: json["storeSignature"],
        shopName: json["shopName"],
        storeAddress: json["storeAddress"],
        activestatus: json["activestatus"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeNumber": storeNumber,
        "email": email,
        "mobileNumber": mobileNumber,
        "name": name,
        "flag": flag,
        "totalLike": totalLike,
        "averageRating": averageRating,
        "totalReviews": totalReviews,
        "notAssociated": notAssociated == null ? [] : List<dynamic>.from(notAssociated!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "storeType": storeType,
        "storeHeading": storeHeading,
        "storeDescription": storeDescription,
        "storeImage": storeImage,
        "delivery": delivery,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "personalProfileStatus": personalProfileStatus,
        "businessProfileStatus": businessProfileStatus,
        "experience": experience,
        "superAdminPermission": superAdminPermission,
        "location": location,
        "profession": profession,
        "websitePermission": websitePermission,
        "fabricStatus": fabricStatus,
        "makingProductList": makingProductList == null ? [] : List<dynamic>.from(makingProductList!.map((x) => x)),
        "measurmentStatus": measurmentStatus,
        "productStatus": productStatus,
        "profileFactoryStatus": profileFactoryStatus,
        "profilePhotoStatus": profilePhotoStatus,
        "profileSignatureStatus": profileSignatureStatus,
        "specialist": specialist == null ? [] : List<dynamic>.from(specialist!.map((x) => x)),
        "storeSignature": storeSignature,
        "shopName": shopName,
        "storeAddress": storeAddress,
        "activestatus": activestatus,
      };
}

class UserRating {
  String? userId;
  String? name;
  String? email;
  String? id;

  UserRating({
    this.userId,
    this.name,
    this.email,
    this.id,
  });

  factory UserRating.fromRawJson(String str) => UserRating.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserRating.fromJson(Map<String, dynamic> json) => UserRating(
        userId: json["userId"],
        name: json["name"],
        email: json["email"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "email": email,
        "_id": id,
      };
}

class Style {
  String? id;
  String? type;
  String? name;
  String? image;
  String? productId;
  int? v;

  Style({
    this.id,
    this.type,
    this.name,
    this.image,
    this.productId,
    this.v,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        id: json["_id"],
        type: json["type"],
        name: json["name"],
        image: json["image"],
        productId: json["product_id"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "type": type,
        "name": name,
        "image": image,
        "product_id": productId,
        "__v": v,
      };
}

class ProductCategoryId {
  String? id;
  String? storeId;
  bool? ownFlag;
  bool? seen;
  String? name;
  String? productNumber;
  String? genderName;
  String? productName;
  String? productImage;
  List<Category>? categories;
  String? createdAt;
  String? updatedAt;
  int? v;

  ProductCategoryId({
    this.id,
    this.storeId,
    this.ownFlag,
    this.seen,
    this.name,
    this.productNumber,
    this.genderName,
    this.productName,
    this.productImage,
    this.categories,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ProductCategoryId.fromRawJson(String str) => ProductCategoryId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductCategoryId.fromJson(Map<String, dynamic> json) => ProductCategoryId(
        id: json["_id"],
        storeId: json["storeId"],
        ownFlag: json["ownFlag"],
        seen: json["seen"],
        name: json["name"],
        productNumber: json["productNumber"],
        genderName: json["genderName"],
        productName: json["productName"],
        productImage: json["productImage"],
        categories:
            json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "ownFlag": ownFlag,
        "seen": seen,
        "name": name,
        "productNumber": productNumber,
        "genderName": genderName,
        "productName": productName,
        "productImage": productImage,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}

class Category {
  String? name;
  String? catImage;
  String? catNumber;
  List<CategoryStyle>? styles;
  String? id;

  Category({
    this.name,
    this.catImage,
    this.catNumber,
    this.styles,
    this.id,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        catImage: json["catImage"],
        catNumber: json["catNumber"],
        styles: json["styles"] == null
            ? []
            : List<CategoryStyle>.from(json["styles"]!.map((x) => CategoryStyle.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "catImage": catImage,
        "catNumber": catNumber,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class CategoryStyle {
  String? catStyleName;
  String? catStyleNumber;
  String? styleImage;
  String? styleGlbImage;
  bool? flag;
  String? id;

  CategoryStyle({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.styleGlbImage,
    this.flag,
    this.id,
  });

  factory CategoryStyle.fromRawJson(String str) => CategoryStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryStyle.fromJson(Map<String, dynamic> json) => CategoryStyle(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        styleImage: json["styleImage"],
        styleGlbImage: json["styleGlbImage"],
        flag: json["flag"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "styleImage": styleImage,
        "styleGlbImage": styleGlbImage,
        "flag": flag,
        "_id": id,
      };
}
