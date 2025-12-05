import 'dart:convert';

import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';

class QuickOrderFormModel {
  String? orderNumber;
  String? id;
  Appointment? appointemnt;
  String? productID;
  String? readymadeID;
  String? readyMadeAccessoriesID;
  String? productAlterationID;
  OrderCustomer? orderCustomer;
  bool? isMarked;
  bool? isBill;
  BillInvoiceForm? bill;
  List<OrderProduct>? orderProduct;
  List<OrderAlterationProduct>? orderAlteration;
  List<OrderReadymadeProduct>? orderReadyMade;
  List<OrderAccessoriesProduct>? orderAccessories;

  QuickOrderFormModel({
    this.orderNumber,
    this.appointemnt,
    this.productID,
    this.readymadeID,
    this.readyMadeAccessoriesID,
    this.productAlterationID,
    this.id,
    this.orderCustomer,
    this.isMarked = false,
    this.isBill = false,
    this.orderProduct,
    this.orderAlteration,
    this.orderReadyMade,
    this.orderAccessories,
    this.bill,
  });

  factory QuickOrderFormModel.fromRawJson(String str) =>
      QuickOrderFormModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderFormModel.fromJson(Map<String, dynamic> json) =>
      QuickOrderFormModel(
        orderNumber:
            json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        productID: json['productID'],
        readymadeID: json['readyMadeProductID'],
        readyMadeAccessoriesID: json['readyMadeAccessoriesID'],
        productAlterationID: json['ProductAlterationID'],
        id: json['_id'],
        isMarked: json['isMarked'],
        isBill: json["isBill"],
        orderCustomer: json["orderCustomer"] == null
            ? null
            : OrderCustomer.fromJson(json["orderCustomer"]),
        orderProduct: json["orderProduct"] == null
            ? []
            : List<OrderProduct>.from(
                json["orderProduct"]!.map((x) => OrderProduct.fromJson(x))),
        orderAlteration: json["orderAlteration"] == null
            ? []
            : List<OrderAlterationProduct>.from(json["orderAlteration"]!
                .map((x) => OrderAlterationProduct.fromJson(x))),
        orderReadyMade: json["orderReadyMade"] == null
            ? []
            : List<OrderReadymadeProduct>.from(json["orderReadyMade"]!
                .map((x) => OrderReadymadeProduct.fromJson(x))),
        orderAccessories: json["orderAccessories"] == null
            ? []
            : List<OrderAccessoriesProduct>.from(json["orderAccessories"]!
                .map((x) => OrderAccessoriesProduct.fromJson(x))),
      );


  Map<String, dynamic> toJson() => {
        "orderNumber": orderNumber,
        "_id": id,
        "productId": productID,
        "readymadeID": readymadeID,
        "readyMadeAccessoriesID": readyMadeAccessoriesID,
        "ProductAlterationID": productAlterationID,
        "isMarked": isMarked,
        "isBill": isBill,
        "orderCustomer": orderCustomer?.toJson(),
        "orderProduct": orderProduct == null
            ? []
            : List<dynamic>.from(orderProduct!.map((x) => x.toJson())),
        "orderAlteration": orderAlteration == null
            ? []
            : List<dynamic>.from(orderAlteration!.map((x) => x.toJson())),
        "orderReadyMade": orderReadyMade == null
            ? []
            : List<dynamic>.from(orderReadyMade!.map((x) => x.toJson())),
        "orderAccessories": orderAccessories == null
            ? []
            : List<dynamic>.from(orderAccessories!.map((x) => x.toJson())),
      };
}

class OrderCustomer {
  String? id;
  String? name;
  String? mobileNumber;
  String? email;
  String? alternateNumber;
  String? gender;
  String? dateOfbirth;
  String? country;
  String? address;
  String? profileImage;
  String? measurementImage1;
  String? measurementImage2;

  OrderCustomer({
    this.id,
    this.name,
    this.mobileNumber,
    this.email,
    this.alternateNumber,
    this.gender,
    this.dateOfbirth,
    this.country,
    this.address,
    this.profileImage,
    this.measurementImage1,
    this.measurementImage2,
  });

  factory OrderCustomer.fromRawJson(String str) =>
      OrderCustomer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderCustomer.fromJson(Map<String, dynamic> json) => OrderCustomer(
        id: json["id"],
        name: json["name"],
        mobileNumber: json["mobileNumber"],
        email: json["email"],
        alternateNumber: json["alternateNumber"],
        gender: json["gender"],
        dateOfbirth: json["dateOfbirth"],
        country: json["country"],
        address: json["address"],
        profileImage: json["profileImage"],
        measurementImage1: json["measurementImage1"],
        measurementImage2: json["measurementImage2"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "mobileNumber": mobileNumber,
        "email": email,
        "alternateNumber": alternateNumber,
        "gender": gender,
        "dateOfbirth": dateOfbirth,
        "country": country,
        "address": address,
        "profileImage": profileImage,
        "measurementImage1": measurementImage1,
        "measurementImage2": measurementImage2,
      };
}

class OrderProduct {
  String? id;
  String? productName;
  String? productImage;
  String? productNumber;
  String? categoryId;
  FabImage? fabric;
  StoreId? storeData;
  String? fabricName;
  String? fabricImage;
  String? tileX;
  String? tileY;
  String? roation;
  bool? glossy;
  String? fabricMaterial;
  String? fabricQuantiy;
  String? fabDashNUmber;
  String? quanityType;
  String? gender;
  String? category;
  bool isSelf;
  String? customerfabricName;
  String? customerOwnFabricImage;
  String? customerfabricMaterial;
  String? customerfabricQuantiy;
  String? customerfabDashNUmber;
  List<OrderProductStyle>? orderProductStyles;
  OrderProductMeasuremnet? orderProductMeasuremnet;
  List<OrdereProductSpeacialInstruction>? ordereProductSpeacialInstruction;
  List<ApointmentContrast>? appointmentContrast;
  OrderProductContrast? orderProductContrast;
  Buttons? buttons;
  Embroidery? embroidery;
  List<ProductImageUrl>? productImageUrl;
  List<PriceBreakupField>? priceBreakupFields;
  double? rate;
  double? price;
  double? total;
  String? gst;
  bool? isLovojFabric;

  OrderProduct({
    this.id,
    this.productName,
    this.storeData,
    this.productImage,
    this.fabric,
    this.categoryId,
    this.productNumber,
    this.fabricName,
    this.fabricImage,
    this.tileX,
    this.tileY,
    this.roation,
    this.glossy,
    this.fabricMaterial,
    this.fabricQuantiy,
    this.fabDashNUmber,
    this.quanityType = 'Mtr',
    this.isSelf = true,
    this.customerfabricName,
    this.customerOwnFabricImage,
    this.customerfabDashNUmber,
    this.customerfabricMaterial,
    this.customerfabricQuantiy,
    this.orderProductStyles,
    this.orderProductMeasuremnet,
    this.ordereProductSpeacialInstruction,
    this.orderProductContrast,
    this.buttons,
    this.embroidery,
    this.gender,
    this.category,
    this.appointmentContrast,
    this.productImageUrl,
    this.rate,
    this.price,
    this.total,
    this.gst,
    this.priceBreakupFields,
    this.isLovojFabric,
  });

  factory OrderProduct.fromRawJson(String str) =>
      OrderProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderProduct.fromJson(Map<String, dynamic> json) => OrderProduct(
        id: json["id"],
        storeData: json['store_data'],
        productName: json["productName"],
        productImage: json["productImage"],
        productNumber: json["productNumber"],
        fabDashNUmber: json['fabricDashNumber'],
        fabricName: json["fabricName"],
        tileX: json["tileX"],
        tileY: json["tileY"],
        roation: json["roation"],
        glossy: json["glossy"],
        fabric: json['fabric'],
        customerfabricName: json["customerfabricName"],
        customerfabDashNUmber: json["customerfabDashNUmber"],
        customerfabricMaterial: json["customerfabricMaterial"],
        customerfabricQuantiy: json["customerfabricQuantiy"],
        fabricImage: json["fabricImage"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantiy: json["fabricQuantiy"],
        quanityType: json["quanityType"],
        isSelf: json['isStoreProduct'],
        gender: json['gender'],
        appointmentContrast: json['appointmentContrast'],
        category: json['category'],
        customerOwnFabricImage: json['customerOwnFabricImage'],
        orderProductStyles: json["orderProductStyles"] == null
            ? []
            : List<OrderProductStyle>.from(json["orderProductStyles"]!
                .map((x) => OrderProductStyle.fromJson(x))),
        orderProductMeasuremnet: json["orderProductMeasuremnet"] == null
            ? null
            : OrderProductMeasuremnet.fromJson(json["orderProductMeasuremnet"]),
        ordereProductSpeacialInstruction:
            json["ordereProductSpeacialInstruction"] == null
                ? []
                : List<OrdereProductSpeacialInstruction>.from(
                    json["ordereProductSpeacialInstruction"]!.map(
                        (x) => OrdereProductSpeacialInstruction.fromJson(x))),
        orderProductContrast: json["orderProductContrast"] == null
            ? null
            : OrderProductContrast.fromJson(json["orderProductContrast"]),
        buttons:
            json["buttons"] == null ? null : Buttons.fromJson(json["buttons"]),
        embroidery: json["embroideryContrast"] == null
            ? null
            : Embroidery.fromJson(json["embroideryContrast"]),
        productImageUrl: json["productImageUrl"] == null
            ? []
            : List<ProductImageUrl>.from(json["productImageUrl"]!
                .map((x) => ProductImageUrl.fromJson(x))),
        rate: json["rate"]?.toDouble(),
        price: json["price"]?.toDouble(),
        isLovojFabric: json["isLovojFabric"],
        total: json["total"]?.toDouble(),
        gst: json["gst"],
    priceBreakupFields: json['priceBreakupFields'] != null
        ? List<PriceBreakupField>.from(
      json['priceBreakupFields'].map((e) => PriceBreakupField(
        name: e['name'],
        price: e['price']?.toDouble(),
      )),
    )
        : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "store_data": storeData,
        "productName": productName,
        "productImage": productImage,
        "productNumber": productNumber,
        "fabricDashNumber": fabDashNUmber,
        "fabricName": fabricName,
        "tileX": tileX,
        "tileY": tileY,
        "roation": roation,
        "glossy": glossy,
        "fabric": fabric,
        "customerfabricName": customerfabricName,
        "customerfabDashNUmber": customerfabDashNUmber,
        "customerfabricMaterial": customerfabricMaterial,
        "customerfabricQuantiy": customerfabricQuantiy,
        "fabricImage": fabricImage,
        "fabricMaterial": fabricMaterial,
        "fabricQuantiy": fabricQuantiy,
        "quanityType": quanityType,
        "isStoreProduct": isSelf,
        "gender": gender,
        "appointmentContrast": appointmentContrast,
        "category": category,
        "customerOwnFabricImage": customerOwnFabricImage,
        "orderProductStyles": orderProductStyles == null
            ? []
            : List<dynamic>.from(orderProductStyles!.map((x) => x.toJson())),
        "orderProductMeasuremnet": orderProductMeasuremnet?.toJson(),
        "ordereProductSpeacialInstruction":
            ordereProductSpeacialInstruction == null
                ? []
                : List<dynamic>.from(
                    ordereProductSpeacialInstruction!.map((x) => x.toJson())),
        "orderProductContrast": orderProductContrast?.toJson(),
        "buttons": buttons?.toJson(),
        "embroideryContrast": embroidery?.toJson(),
        "productImageUrl": productImageUrl == null
            ? []
            : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        "rate": rate,
        "price": price,
        "total": total,
        "gst": gst,
        "isLovojFabric": isLovojFabric,
    "priceBreakupFields": priceBreakupFields
        ?.map((e) => {
      'name': e.name,
      'price': e.price,
    })
        .toList(),
      };
}

class Buttons {
  String? buttonsDefault;
  String? buttonType;
  String? button;
  String? buttonHole;
  String? buttonthread;

  Buttons({
    this.buttonsDefault,
    this.buttonType,
    this.button,
    this.buttonHole,
    this.buttonthread,
  });

  factory Buttons.fromRawJson(String str) => Buttons.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Buttons.fromJson(Map<String, dynamic> json) => Buttons(
        buttonsDefault: json["default"],
        buttonType: json["buttonType"],
        button: json["button"],
        buttonHole: json["buttonHole"],
        buttonthread: json["buttonthread"],
      );

  Map<String, dynamic> toJson() => {
        "default": buttonsDefault,
        "buttonType": buttonType,
        "button": button,
        "buttonHole": buttonHole,
        "buttonthread": buttonthread,
      };
}

class Embroidery {
  String? text;
  String? font;
  String? threadColor;
  String? postion;

  Embroidery({
    this.text,
    this.font,
    this.threadColor,
    this.postion,
  });

  factory Embroidery.fromRawJson(String str) =>
      Embroidery.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Embroidery.fromJson(Map<String, dynamic> json) => Embroidery(
        text: json["text"],
        font: json["font"],
        threadColor: json["threadColor"],
        postion: json["postion"],
      );

  Map<String, dynamic> toJson() => {
        "text": text,
        "font": font,
        "threadColor": threadColor,
        "postion": postion,
      };
}

class OrderProductContrast {
  List<StyleContrast>? styleContrast;

  OrderProductContrast({
    this.styleContrast,
  });

  factory OrderProductContrast.fromRawJson(String str) =>
      OrderProductContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderProductContrast.fromJson(Map<String, dynamic> json) =>
      OrderProductContrast(
        styleContrast: json["styleContrast"] == null
            ? []
            : List<StyleContrast>.from(
                json["styleContrast"]!.map((x) => StyleContrast.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "styleContrast": styleContrast == null
            ? []
            : List<dynamic>.from(styleContrast!.map((x) => x.toJson())),
      };
}

class StyleContrast {
  String? styleCategory;
  String? styleName;
  String? styleImage;
  String? stylePostion;
  String? fabricName;
  String? fabricMaterila;
  String? fabricImage;
  String? fabricNumber;
  String? fabricQuantity;
  String? quantitytype;

  StyleContrast({
    this.styleCategory,
    this.styleName,
    this.styleImage,
    this.stylePostion,
    this.fabricName,
    this.fabricMaterila,
    this.fabricImage,
    this.fabricNumber,
    this.fabricQuantity,
    this.quantitytype,
  });

  factory StyleContrast.fromRawJson(String str) =>
      StyleContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StyleContrast.fromJson(Map<String, dynamic> json) => StyleContrast(
        styleCategory: json["styleCategory"],
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        stylePostion: json["stylePostion"],
        fabricName: json["fabricName"],
        fabricMaterila: json["fabricMaterila"],
        fabricImage: json["fabricImage"],
        fabricNumber: json["fabricNumber"],
        fabricQuantity: json["fabricQuantity"],
        quantitytype: json["quantitytype"],
      );

  Map<String, dynamic> toJson() => {
        "styleCategory": styleCategory,
        "styleName": styleName,
        "styleImage": styleImage,
        "fabricName": fabricName,
        "stylePostion": stylePostion,
        "fabricMaterila": fabricMaterila,
        "fabricImage": fabricImage,
        "fabricNumber": fabricNumber,
        "fabricQuantity": fabricQuantity,
        "quantitytype": quantitytype,
      };
}

class OrderProductMeasuremnet {
  List<Custom>? custom;
  List<String>? voiceNote;
  dynamic notes;
  dynamic aiImages;
  dynamic aiSimulation;
  String? readymade;

  OrderProductMeasuremnet({
    this.custom,
    this.notes,
    this.aiImages,
    this.aiSimulation,
    this.voiceNote,
    this.readymade,
  });

  factory OrderProductMeasuremnet.fromRawJson(String str) =>
      OrderProductMeasuremnet.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderProductMeasuremnet.fromJson(Map<String, dynamic> json) =>
      OrderProductMeasuremnet(
          custom: json["custom"] == null
              ? []
              : List<Custom>.from(
                  json["custom"]!.map((x) => Custom.fromJson(x))),
          notes: json["notes"],
          aiImages: json["aiImages"],
          aiSimulation: json["aiSimulation"],
          readymade: json["readymade"],
          voiceNote: json['voiceNote'] == null ? [] : List<String>.from(json['voiceNote']!.map((x) => x)));

  Map<String, dynamic> toJson() => {
        "custom": custom == null
            ? []
            : List<dynamic>.from(custom!.map((x) => x.toJson())),
        "notes": notes,
        "aiImages": aiImages,
        "aiSimulation": aiSimulation,
        "readymade": readymade,
        "voiceNote": voiceNote == null ? null : List<dynamic>.from(voiceNote!.map((x) => x)),
      };
}

class Custom {
  String? mesaurementName;
  String? mesaurementImage;
  String? size;
  String? alt1;
  String? alt2;

  Custom({
    this.mesaurementName,
    this.mesaurementImage,
    this.size,
    this.alt1,
    this.alt2,
  });

  factory Custom.fromRawJson(String str) => Custom.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Custom.fromJson(Map<String, dynamic> json) => Custom(
        mesaurementName: json["mesaurementName"],
        mesaurementImage: json["mesaurementImage"] != null
            ? json["mesaurementImage"]
            : json['customerOwnMeasurmentImage'] != null
                ? json['customerOwnMeasurmentImage']
                : null,
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
      );

  Map<String, dynamic> toJson() => {
        "mesaurementName": mesaurementName,
        "mesaurementImage": mesaurementImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
      };
}

class OrderProductStyle {
  String? id;
  String? styleCategory;
  String? styleName;
  String? styleImage;
  String? styleNumber;

  OrderProductStyle({
    this.id,
    this.styleCategory,
    this.styleName,
    this.styleImage,
    this.styleNumber,
  });

  factory OrderProductStyle.fromRawJson(String str) =>
      OrderProductStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderProductStyle.fromJson(Map<String, dynamic> json) =>
      OrderProductStyle(
        styleCategory: json["styleCategory"],
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        styleNumber: json["styleNumber"],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        "styleCategory": styleCategory,
        "styleName": styleName,
        "styleImage": styleImage,
        "styleNumber": styleNumber,
      };
}

class OrdereProductSpeacialInstruction {
  List<String>? pictures;
  List<String>? drawings;
  List<String>? notes;
  List<String>? voiceNotes;

  OrdereProductSpeacialInstruction({
    this.pictures,
    this.drawings,
    this.notes,
    this.voiceNotes,
  });

  factory OrdereProductSpeacialInstruction.fromRawJson(String str) =>
      OrdereProductSpeacialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrdereProductSpeacialInstruction.fromJson(
          Map<String, dynamic> json) =>
      OrdereProductSpeacialInstruction(
        pictures: json["pictures"] == null
            ? []
            : List<String>.from(json["pictures"]!.map((x) => x)),
        drawings: json["drawings"] == null
            ? []
            : List<String>.from(json["drawings"]!.map((x) => x)),
        notes: json["notes"] == null
            ? []
            : List<String>.from(json["notes"]!.map((x) => x)),
        voiceNotes: json["voiceNotes"] == null
            ? []
            : List<String>.from(json["voiceNotes"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "pictures":
            pictures == null ? [] : List<dynamic>.from(pictures!.map((x) => x)),
        "drawings":
            drawings == null ? [] : List<dynamic>.from(drawings!.map((x) => x)),
        "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x)),
        "voiceNotes": voiceNotes == null
            ? []
            : List<dynamic>.from(voiceNotes!.map((x) => x)),
      };
}

class OrderReadymadeProduct {
  String? id;
  String? gender;
  String? productImage;
  String? productName;
  String? productPrice;
  String? productNumber;
  String? productID;
  Map<String, dynamic>? productSize;

  OrderReadymadeProduct(
      {this.id,
      this.gender,
      this.productName,
      this.productImage,
      this.productPrice,
      this.productSize,
      this.productNumber,
      this.productID});

  factory OrderReadymadeProduct.fromRawJson(String str) =>
      OrderReadymadeProduct.fromRawJson(jsonDecode(str));

  String toRawJson() => jsonEncode(toJson());

  factory OrderReadymadeProduct.fromJson(Map<String, dynamic> json) =>
      OrderReadymadeProduct(
        id: json["id"],
        gender: json["gender"],
        productName: json["productName"],
        productImage: json["productImage"],
        productNumber: json["productNumber"],
        productID: json["id"],
        productPrice: json["productPrice"],
        productSize: json["productSize"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "gender": gender,
        "productName": productName,
        "productImage": productImage,
        "productPrice": productPrice,
        "productNumber": productNumber,
        "productID": productID,
        "productSize": productSize,
      };
}

class OrderAccessoriesProduct {
  String? id;
  String? gender;
  String? productImage;
  String? accessoriesName;
  String? accessoriesNumber;
  String? productID;
  String? accessoriesPrice;
  String? quantity;

  OrderAccessoriesProduct({
    this.id,
    this.gender,
    this.productImage,
    this.accessoriesName,
    this.accessoriesNumber,
    this.productID,
    this.accessoriesPrice,
    this.quantity,
  });

  factory OrderAccessoriesProduct.fromRawJson(String str) =>
      OrderAccessoriesProduct.fromRawJson(jsonDecode(str));

  String toRawJson() => jsonEncode(toJson());

  factory OrderAccessoriesProduct.fromJson(Map<String, dynamic> json) =>
      OrderAccessoriesProduct(
        id: json["id"],
        gender: json["gender"],
        productImage: json["productImage"],
        accessoriesName: json["accessoriesName"],
        accessoriesPrice: json["accessoriesPrice"],
        accessoriesNumber: json["accessoriesNumber"],
        productID: json["productID"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "gender": gender,
        "productImage": productImage,
        "accessoriesName": accessoriesName,
        "accessoriesPrice": accessoriesPrice,
        "accessoriesNumber": accessoriesNumber,
        "productID": productID,
        "quantity": quantity,
      };
}

class OrderAlterationProduct {
  String? id;
  String? alterProductName;
  List<String>? alterfrontImages;
  List<String>? alterbackImages;
  OrderProductMeasuremnet? alterProductMeasuremnet;
  List<OrdereProductSpeacialInstruction>? alterProductSpeacialInstruction;

  OrderAlterationProduct({
    this.id,
    this.alterProductName,
    this.alterfrontImages,
    this.alterbackImages,
    this.alterProductMeasuremnet,
    this.alterProductSpeacialInstruction,
  });

  factory OrderAlterationProduct.fromJson(Map<String, dynamic> json) {
    return OrderAlterationProduct(
      id: json['_id'],
      alterProductName: json['alterProductName'],
      alterfrontImages: json['alterfrontImages'] != null
          ? List<String>.from(json['alterfrontImages'])
          : null,
      alterbackImages: json['alterbackImages'] != null
          ? List<String>.from(json['alterbackImages'])
          : null,
      alterProductMeasuremnet: json['alterProductMeasuremnet'] != null
          ? OrderProductMeasuremnet.fromJson(json['alterProductMeasuremnet'])
          : null,
      alterProductSpeacialInstruction:
          json['alterProductSpeacialInstruction'] != null
              ? List<OrdereProductSpeacialInstruction>.from(
                  json['alterProductSpeacialInstruction']
                      .map((x) => OrdereProductSpeacialInstruction.fromJson(x)))
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "alterProductName": alterProductName,
        "alterfrontImages": alterfrontImages,
        "alterbackImages": alterbackImages,
        "alterProductMeasuremnet": alterProductMeasuremnet?.toJson(),
        "alterProductSpeacialInstruction":
            alterProductSpeacialInstruction == null
                ? null
                : List<dynamic>.from(
                    alterProductSpeacialInstruction!.map((e) => e.toJson())),
      };
}

class ApointmentContrast {
  String? id;
  String? name;
  String? type;
  String? price;
  String? currency;
  String? productId;
  String? imageUrl;
  String? fabricImageUrl;
  String? contrastType;
  int? v;
  String? colorCode;

  ApointmentContrast({
    this.id,
    this.name,
    this.type,
    this.price,
    this.currency,
    this.productId,
    this.imageUrl,
    this.fabricImageUrl,
    this.contrastType,
    this.v,
    this.colorCode,
  });

  factory ApointmentContrast.fromRawJson(String str) =>
      ApointmentContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ApointmentContrast.fromJson(Map<String, dynamic> json) =>
      ApointmentContrast(
        id: json["_id"],
        name: json["name"],
        type: json["type"],
        price: json["price"] == null ? null : json["price"].toString(),
        currency: json["currency"],
        productId: json["product_id"],
        imageUrl: json["image_url"],
        fabricImageUrl: json["fabric_image_url"],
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
        "contrast_type": contrastType,
        "__v": v,
        "color_code": colorCode,
      };
}
