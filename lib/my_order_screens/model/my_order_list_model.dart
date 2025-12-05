import 'dart:convert';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';

class MyOrderListModel {
  bool? success;
  String? message;
  int? totalOrders;
  int? totalPages;
  int? pageNumber;
  List<OfflineCustomer>? offlineCustomers;
  List<B2COrder>? onlineCustomers;

  MyOrderListModel({
    this.success,
    this.message,
    this.totalOrders,
    this.totalPages,
    this.pageNumber,
    this.offlineCustomers,
    this.onlineCustomers,
  });

  factory MyOrderListModel.fromRawJson(String str) => MyOrderListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderListModel.fromJson(Map<String, dynamic> json) => MyOrderListModel(
        success: json["success"],
        message: json["message"],
        totalOrders: json["totalOrders"],
        totalPages: json["totalPage"],
        pageNumber: json["page"],
        offlineCustomers: json["b2b_orders"] == null
            ? []
            : List<OfflineCustomer>.from(json["b2b_orders"]!.map((x) => OfflineCustomer.fromJson(x))),
        onlineCustomers:
            json["b2c_orders"] == null ? [] : List<B2COrder>.from(json["b2c_orders"]!.map((x) => B2COrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalOrders": totalOrders,
        "totalPages": totalPages,
        "PageNumber": pageNumber,
        "b2b_orders": offlineCustomers == null ? [] : List<dynamic>.from(offlineCustomers!.map((x) => x.toJson())),
        "b2c_orders": onlineCustomers == null ? [] : List<dynamic>.from(onlineCustomers!.map((x) => x.toJson())),
      };
}

class B2COrder {
  String? id;
  String? totalAmount;
  String? paymentStatus;
  String? orderStatus;
  String? createdAt;
  String? order_number;
  CustomerData? customerData;
  AddressData? addressData;
  StylistData? stylistData;
  List<B2COrderProduct>? products;

  B2COrder({
    this.id,
    this.totalAmount,
    this.paymentStatus,
    this.orderStatus,
    this.createdAt,
    this.customerData,
    this.products,
    this.addressData,
    this.order_number,
    this.stylistData,
  });

  factory B2COrder.fromRawJson(String str) => B2COrder.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2COrder.fromJson(Map<String, dynamic> json) => B2COrder(
        id: json["_id"],
        totalAmount: json["total_amount"].toString(),
        paymentStatus: json["payment_status"],
        orderStatus: json["order_status"],
        order_number: json['order_number'],
        createdAt: json["createdAt"],
        stylistData: json["stylist_data"] == null ? null : StylistData.fromJson(json["stylist_data"]),
        customerData: json["customer_data"] == null ? null : CustomerData.fromJson(json["customer_data"]),
        products: json["products"] == null
            ? []
            : List<B2COrderProduct>.from(json["products"]!.map((x) => B2COrderProduct.fromJson(x))),
        addressData: json['address_data'] == null ? null : AddressData.fromJson(json['address_data']),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "total_amount": totalAmount,
        "order_number": order_number,
        "payment_status": paymentStatus,
        "order_status": orderStatus,
        "createdAt": createdAt,
        "address_data": addressData,
        "customer_data": customerData?.toJson(),
        "stylist_data": stylistData?.toJson(),
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class CustomerData {
  String? id;
  String? email;
  String? socialId;
  String? type;
  String? name;
  String? role;
  String? createdAt;
  String? updatedAt;
  String? v;
  String? mobileNumber;

  CustomerData({
    this.id,
    this.email,
    this.socialId,
    this.type,
    this.name,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.mobileNumber,
  });

  factory CustomerData.fromRawJson(String str) => CustomerData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerData.fromJson(Map<String, dynamic> json) => CustomerData(
        id: json["_id"],
        email: json["email"],
        socialId: json["socialId"],
        type: json["type"],
        name: json["name"],
        role: json["role"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"].toString(),
        mobileNumber: json["mobileNumber"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "socialId": socialId,
        "type": type,
        "name": name,
        "role": role,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "mobileNumber": mobileNumber,
      };
}

class B2COrderProduct {
  B2CProductData? productData;
  List<B2CProductStyle>? styles;
  List<B2CContrast>? contrasts;
  List<B2CMeasurement>? measurements;
  List<B2CSpecialInstruction>? specialInstructions;
  List<WorkerStatus>? workerStatus;

  B2COrderProduct({
    this.productData,
    this.styles,
    this.contrasts,
    this.measurements,
    this.specialInstructions,
    this.workerStatus,
  });

  factory B2COrderProduct.fromRawJson(String str) => B2COrderProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2COrderProduct.fromJson(Map<String, dynamic> json) => B2COrderProduct(
        productData: json["product_data"] == null ? null : B2CProductData.fromJson(json["product_data"]),
        styles: json["styles"] == null
            ? []
            : List<B2CProductStyle>.from(json["styles"]!.map((x) => B2CProductStyle.fromJson(x))),
        contrasts: json["contrasts"] == null
            ? []
            : List<B2CContrast>.from(json["contrasts"]!.map((x) => B2CContrast.fromJson(x))),
        measurements: json["measurements"] == null
            ? []
            : List<B2CMeasurement>.from(json["measurements"]!.map((x) => B2CMeasurement.fromJson(x))),
        workerStatus: json["worker_status"] == null
            ? []
            : List<WorkerStatus>.from(json["worker_status"]!.map((x) => WorkerStatus.fromJson(x))),
        specialInstructions: json["special_instructions"] == null
            ? []
            : List<B2CSpecialInstruction>.from(
                json["special_instructions"]!.map((x) => B2CSpecialInstruction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product_data": productData?.toJson(),
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "contrasts": contrasts == null ? [] : List<dynamic>.from(contrasts!.map((x) => x.toJson())),
        "measurements": measurements == null ? [] : List<dynamic>.from(measurements!.map((x) => x.toJson())),
        "worker_status": workerStatus == null ? [] : List<dynamic>.from(workerStatus!.map((x) => x.toJson())),
        "special_instructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
      };
}

class B2CContrast {
  String? id;
  String? name;
  String? type;
  String? price;
  String? currency;
  String? productId;
  String? imageUrl;
  String? fabricImageUrl;
  FabImage? fabricId;
  String? contrastType;
  int? v;
  String? colorCode;

  B2CContrast({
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

  factory B2CContrast.fromRawJson(String str) => B2CContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2CContrast.fromJson(Map<String, dynamic> json) => B2CContrast(
        id: json["_id"],
        name: json["name"],
        type: json["type"],
        price: json["price"] == null ? null : json["price"].toString(),
        currency: json["currency"],
        productId: json["product_id"],
        imageUrl: json["image_url"],
        fabricImageUrl: json["fabric_image_url"],
        fabricId: json["fabric_id"] == null ? null : FabImage.fromJson(json["fabric_id"]),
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

class B2CMeasurement {
  String? id;
  String? productId;
  String? type;
  String? value;
  String? unit;
  String? imageUrl;
  String? alt1;
  String? alt2;
  String? context;
  String? v;
  String? createdAt;
  String? updatedAt;

  B2CMeasurement({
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

  factory B2CMeasurement.fromRawJson(String str) => B2CMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2CMeasurement.fromJson(Map<String, dynamic> json) => B2CMeasurement(
        id: json["_id"],
        productId: json["product_id"],
        type: json["type"],
        value: json["value"],
        unit: json["unit"],
        imageUrl: json["image_url"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        context: json["context"],
        v: json["__v"].toString(),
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

class B2CProductData {
  String? id;
  String? price;
  String? category;
  String? gender;
  String? type;
  String? storeId;
  List<ProductImageUrl>? productImageUrl;
  double? fabricQuantity;
  String? unit;
  String? v;
  StoreId? storeData;
  String? quantity;
  FabImage? fabricData;
  CategoryData? categoryData;

  B2CProductData({
    this.id,
    this.price,
    this.category,
    this.gender,
    this.type,
    this.storeId,
    this.productImageUrl,
    this.fabricQuantity,
    this.unit,
    this.v,
    this.storeData,
    this.quantity,
    this.fabricData,
    this.categoryData,
  });

  factory B2CProductData.fromRawJson(String str) => B2CProductData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2CProductData.fromJson(Map<String, dynamic> json) => B2CProductData(
        id: json["_id"],
        price: json["price"].toString(),
        category: json["category"],
        gender: json["gender"],
        type: json["type"],
        storeId: json["store_id"],
        productImageUrl: json["product_image_url"] == null
            ? []
            : List<ProductImageUrl>.from(json["product_image_url"]!.map((x) => ProductImageUrl.fromJson(x))),
        fabricQuantity: json["fabric_quantity"]?.toDouble(),
        unit: json["unit"],
        v: json["__v"].toString(),
        storeData: json["store_data"] == null ? null : StoreId.fromJson(json["store_data"]),
        quantity: json["quantity"].toString(),
        fabricData: json["fabric_data"] == null ? null : FabImage.fromJson(json["fabric_data"]),
        categoryData: json["category_data"] == null ? null : CategoryData.fromJson(json["category_data"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "price": price,
        "category": category,
        "gender": gender,
        "type": type,
        "store_id": storeId,
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        "fabric_quantity": fabricQuantity,
        "unit": unit,
        "__v": v,
        "store_data": storeData?.toJson(),
        "quantity": quantity,
        "fabric_data": fabricData?.toJson(),
        "category_data": categoryData?.toJson(),
      };
}

class CategoryData {
  String? id;
  bool? ownFlag;
  bool? seen;
  String? name;
  String? productNumber;
  String? genderName;
  String? productName;
  String? productImage;
  List<CategoryDataCategory>? categories;
  String? createdAt;
  String? updatedAt;
  int? v;

  CategoryData({
    this.id,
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

  factory CategoryData.fromRawJson(String str) => CategoryData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryData.fromJson(Map<String, dynamic> json) => CategoryData(
        id: json["_id"],
        ownFlag: json["ownFlag"],
        seen: json["seen"],
        name: json["name"],
        productNumber: json["productNumber"],
        genderName: json["genderName"],
        productName: json["productName"],
        productImage: json["productImage"],
        categories: json["categories"] == null
            ? []
            : List<CategoryDataCategory>.from(json["categories"]!.map((x) => CategoryDataCategory.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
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

class CategoryDataCategory {
  String? name;
  String? catImage;
  String? catNumber;
  List<CategoryStyle>? styles;
  String? id;

  CategoryDataCategory({
    this.name,
    this.catImage,
    this.catNumber,
    this.styles,
    this.id,
  });

  factory CategoryDataCategory.fromRawJson(String str) => CategoryDataCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryDataCategory.fromJson(Map<String, dynamic> json) => CategoryDataCategory(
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

class B2CProductStyle {
  String? id;
  String? type;
  String? name;
  String? image;
  String? productId;
  String? v;

  B2CProductStyle({
    this.id,
    this.type,
    this.name,
    this.image,
    this.productId,
    this.v,
  });

  factory B2CProductStyle.fromRawJson(String str) => B2CProductStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2CProductStyle.fromJson(Map<String, dynamic> json) => B2CProductStyle(
        id: json["_id"],
        type: json["type"],
        name: json["name"],
        image: json["image"],
        productId: json["product_id"],
        v: json["__v"].toString(),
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

class AddressData {
  String? id;
  String? customerId;
  String? fullName;
  String? mobileNumber;
  String? email;
  String? address1;
  String? landmark;
  int? pincode;
  String? cityName;
  String? state;
  String? country;
  bool? defaultAddress;
  int? v;

  AddressData({
    this.id,
    this.customerId,
    this.fullName,
    this.mobileNumber,
    this.email,
    this.address1,
    this.landmark,
    this.pincode,
    this.cityName,
    this.state,
    this.country,
    this.defaultAddress,
    this.v,
  });

  factory AddressData.fromRawJson(String str) => AddressData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressData.fromJson(Map<String, dynamic> json) => AddressData(
        id: json["_id"],
        customerId: json["customer_id"],
        fullName: json["full_name"],
        mobileNumber: json["mobile_number"],
        email: json['email'],
        address1: json["address_1"],
        landmark: json["landmark"],
        pincode: json["pincode"],
        cityName: json["city_name"],
        state: json["state"],
        country: json["country"],
        defaultAddress: json["default_address"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "customer_id": customerId,
        "full_name": fullName,
        "mobile_number": mobileNumber,
        "email": email,
        "address_1": address1,
        "landmark": landmark,
        "pincode": pincode,
        "city_name": cityName,
        "state": state,
        "country": country,
        "default_address": defaultAddress,
        "__v": v,
      };
}

class WorkerStatus {
  String? id;
  String? storeId;
  String? productId;
  dynamic workerId;
  String? status;
  dynamic timerStart;
  dynamic timerEnd;
  String? role;
  int? v;
  String? createdAt;
  String? updatedAt;

  WorkerStatus({
    this.id,
    this.storeId,
    this.productId,
    this.workerId,
    this.status,
    this.timerStart,
    this.timerEnd,
    this.role,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  factory WorkerStatus.fromRawJson(String str) => WorkerStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WorkerStatus.fromJson(Map<String, dynamic> json) => WorkerStatus(
        id: json["_id"],
        storeId: json["store_id"],
        productId: json["product_id"],
        workerId: json["worker_id"],
        status: json["status"],
        timerStart: json["timer_start"],
        timerEnd: json["timer_end"],
        role: json["role"],
        v: json["__v"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "store_id": storeId,
        "product_id": productId,
        "worker_id": workerId,
        "status": status,
        "timer_start": timerStart,
        "timer_end": timerEnd,
        "role": role,
        "__v": v,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}

class B2CSpecialInstruction {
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

  B2CSpecialInstruction({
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

  factory B2CSpecialInstruction.fromRawJson(String str) => B2CSpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2CSpecialInstruction.fromJson(Map<String, dynamic> json) => B2CSpecialInstruction(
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

class StylistData {
  String? id;
  String? email;
  bool? superAdminPermission;
  bool? websitePermission;
  String? password;
  String? showPassword;
  String? mobileNumber;
  String? name;
  String? stylishlocation;
  List<dynamic>? makingProductList;
  List<dynamic>? specialist;
  String? role;
  bool? activestatus;
  List<dynamic>? associate;
  List<dynamic>? associated;
  String? profileImageUrl;
  String? gender;
  String? typeOfStylist;
  bool? personalProfileStatus;
  bool? businessProfileStatus;
  bool? profilePhotoStatus;
  bool? profileSignatureStatus;
  bool? profileFactoryStatus;
  bool? productStatus;
  bool? measurmentStatus;
  bool? fabricStatus;
  String? createdBy;
  List<String>? workingLocations;
  String? createdAt;
  String? updatedAt;
  int? v;

  StylistData({
    this.id,
    this.email,
    this.superAdminPermission,
    this.websitePermission,
    this.password,
    this.showPassword,
    this.mobileNumber,
    this.name,
    this.stylishlocation,
    this.makingProductList,
    this.specialist,
    this.role,
    this.activestatus,
    this.associate,
    this.associated,
    this.profileImageUrl,
    this.gender,
    this.typeOfStylist,
    this.personalProfileStatus,
    this.businessProfileStatus,
    this.profilePhotoStatus,
    this.profileSignatureStatus,
    this.profileFactoryStatus,
    this.productStatus,
    this.measurmentStatus,
    this.fabricStatus,
    this.createdBy,
    this.workingLocations,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory StylistData.fromRawJson(String str) => StylistData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistData.fromJson(Map<String, dynamic> json) => StylistData(
        id: json["_id"],
        email: json["email"],
        superAdminPermission: json["superAdminPermission"],
        websitePermission: json["websitePermission"],
        password: json["password"],
        showPassword: json["showPassword"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        stylishlocation: json["stylishlocation"],
        makingProductList:
            json["makingProductList"] == null ? [] : List<dynamic>.from(json["makingProductList"]!.map((x) => x)),
        specialist: json["specialist"] == null ? [] : List<dynamic>.from(json["specialist"]!.map((x) => x)),
        role: json["role"],
        activestatus: json["activestatus"],
        associate: json["Associate"] == null ? [] : List<dynamic>.from(json["Associate"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<dynamic>.from(json["Associated"]!.map((x) => x)),
        profileImageUrl: json["profile_image_url"],
        gender: json["gender"],
        typeOfStylist: json["typeOfStylist"],
        personalProfileStatus: json["personalProfileStatus"],
        businessProfileStatus: json["businessProfileStatus"],
        profilePhotoStatus: json["profilePhotoStatus"],
        profileSignatureStatus: json["profileSignatureStatus"],
        profileFactoryStatus: json["profileFactoryStatus"],
        productStatus: json["productStatus"],
        measurmentStatus: json["measurmentStatus"],
        fabricStatus: json["fabricStatus"],
        createdBy: json["created_by"],
        workingLocations:
            json["working_locations"] == null ? [] : List<String>.from(json["working_locations"]!.map((x) => x)),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "superAdminPermission": superAdminPermission,
        "websitePermission": websitePermission,
        "password": password,
        "showPassword": showPassword,
        "mobileNumber": mobileNumber,
        "name": name,
        "stylishlocation": stylishlocation,
        "makingProductList": makingProductList == null ? [] : List<dynamic>.from(makingProductList!.map((x) => x)),
        "specialist": specialist == null ? [] : List<dynamic>.from(specialist!.map((x) => x)),
        "role": role,
        "activestatus": activestatus,
        "Associate": associate == null ? [] : List<dynamic>.from(associate!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "profile_image_url": profileImageUrl,
        "gender": gender,
        "typeOfStylist": typeOfStylist,
        "personalProfileStatus": personalProfileStatus,
        "businessProfileStatus": businessProfileStatus,
        "profilePhotoStatus": profilePhotoStatus,
        "profileSignatureStatus": profileSignatureStatus,
        "profileFactoryStatus": profileFactoryStatus,
        "productStatus": productStatus,
        "measurmentStatus": measurmentStatus,
        "fabricStatus": fabricStatus,
        "created_by": createdBy,
        "working_locations": workingLocations == null ? [] : List<dynamic>.from(workingLocations!.map((x) => x)),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}
