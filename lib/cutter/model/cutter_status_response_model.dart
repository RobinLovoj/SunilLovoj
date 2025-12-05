import 'dart:convert';

class CutterStatusResponseModel {
    bool? success;
    String? message;
    int? totalCount;
    int? page;
    ShowingResult? showingResult;
    int? count;
    List<MyOrder>? myOrders;

    CutterStatusResponseModel({
        this.success,
        this.message,
        this.totalCount,
        this.page,
        this.showingResult,
        this.count,
        this.myOrders,
    });

    factory CutterStatusResponseModel.fromRawJson(String str) => CutterStatusResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CutterStatusResponseModel.fromJson(Map<String, dynamic> json) => CutterStatusResponseModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        myOrders: json["myOrders"] == null ? [] : List<MyOrder>.from(json["myOrders"]!.map((x) => MyOrder.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResult": showingResult?.toJson(),
        "count": count,
        "myOrders": myOrders == null ? [] : List<dynamic>.from(myOrders!.map((x) => x.toJson())),
    };
}

class MyOrder {
    String? id;
    DateTime? createdAt;
    List<QuickOrderStatusOrder>? quickOrderStatus;
    List<dynamic>? quickOrderStatusonline;
    WorkerInfo? workerInfo;
    List<ProductDatum>? productData;

    MyOrder({
        this.id,
        this.createdAt,
        this.quickOrderStatus,
        this.quickOrderStatusonline,
        this.workerInfo,
        this.productData,
    });

    factory MyOrder.fromRawJson(String str) => MyOrder.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MyOrder.fromJson(Map<String, dynamic> json) => MyOrder(
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        quickOrderStatus: json["quickOrderStatus"] == null ? [] : List<QuickOrderStatusOrder>.from(json["quickOrderStatus"]!.map((x) => QuickOrderStatusOrder.fromJson(x))),
        quickOrderStatusonline: json["quickOrderStatusonline"] == null ? [] : List<dynamic>.from(json["quickOrderStatusonline"]!.map((x) => x)),
        workerInfo: json["WorkerInfo"] == null ? null : WorkerInfo.fromJson(json["WorkerInfo"]),
        productData: json["productData"] == null ? [] : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "quickOrderStatus": quickOrderStatus == null ? [] : List<dynamic>.from(quickOrderStatus!.map((x) => x.toJson())),
        "quickOrderStatusonline": quickOrderStatusonline == null ? [] : List<dynamic>.from(quickOrderStatusonline!.map((x) => x)),
        "WorkerInfo": workerInfo?.toJson(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
    };
}

class ProductDatum {
    ProductData? productData;
    Data? measurementData;
    ContrastsData? contrastsData;
    Data? specialInstructionData;
    BillingData? billingData;

    ProductDatum({
        this.productData,
        this.measurementData,
        this.contrastsData,
        this.specialInstructionData,
        this.billingData,
    });

    factory ProductDatum.fromRawJson(String str) => ProductDatum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        productData: json["productData"] == null ? null : ProductData.fromJson(json["productData"]),
        measurementData: json["measurementData"] == null ? null : Data.fromJson(json["measurementData"]),
        contrastsData: json["contrastsData"] == null ? null : ContrastsData.fromJson(json["contrastsData"]),
        specialInstructionData: json["specialInstructionData"] == null ? null : Data.fromJson(json["specialInstructionData"]),
        billingData: json["billingData"] == null ? null : BillingData.fromJson(json["billingData"]),
    );

    Map<String, dynamic> toJson() => {
        "productData": productData?.toJson(),
        "measurementData": measurementData?.toJson(),
        "contrastsData": contrastsData?.toJson(),
        "specialInstructionData": specialInstructionData?.toJson(),
        "billingData": billingData?.toJson(),
    };
}

class BillingData {
    String? id;
    String? storeId;
    String? customerId;
    List<CustomersSection>? customersSection;
    List<OrderSection>? orderSection;
    List<CoastSection>? coastSection;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    BillingData({
        this.id,
        this.storeId,
        this.customerId,
        this.customersSection,
        this.orderSection,
        this.coastSection,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory BillingData.fromRawJson(String str) => BillingData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BillingData.fromJson(Map<String, dynamic> json) => BillingData(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        customersSection: json["CustomersSection"] == null ? [] : List<CustomersSection>.from(json["CustomersSection"]!.map((x) => CustomersSection.fromJson(x))),
        orderSection: json["OrderSection"] == null ? [] : List<OrderSection>.from(json["OrderSection"]!.map((x) => OrderSection.fromJson(x))),
        coastSection: json["CoastSection"] == null ? [] : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "CustomersSection": customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x.toJson())),
        "OrderSection": orderSection == null ? [] : List<dynamic>.from(orderSection!.map((x) => x.toJson())),
        "CoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}

class CoastSection {
    bool? pickupFromStore;
    bool? deliveryAddress;
    int? deliveryCoast;
    String? coupon;
    int? subTotal;
    int? deliveryCharges;
    int? couponAmount;
    int? cgst;
    int? sgst;
    int? totalAmount;
    int? paymentAdvance;
    int? pendingAmount;
    DateTime? deliveryDate;
    DateTime? alternationDate;
    bool? invoice;
    bool? measurements;
    bool? stylesAndFabrics;
    String? id;

    CoastSection({
        this.pickupFromStore,
        this.deliveryAddress,
        this.deliveryCoast,
        this.coupon,
        this.subTotal,
        this.deliveryCharges,
        this.couponAmount,
        this.cgst,
        this.sgst,
        this.totalAmount,
        this.paymentAdvance,
        this.pendingAmount,
        this.deliveryDate,
        this.alternationDate,
        this.invoice,
        this.measurements,
        this.stylesAndFabrics,
        this.id,
    });

    factory CoastSection.fromRawJson(String str) => CoastSection.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CoastSection.fromJson(Map<String, dynamic> json) => CoastSection(
        pickupFromStore: json["PickupFromStore"],
        deliveryAddress: json["DeliveryAddress"],
        deliveryCoast: json["DeliveryCoast"],
        coupon: json["Coupon"],
        subTotal: json["SubTotal"],
        deliveryCharges: json["DeliveryCharges"],
        couponAmount: json["CouponAmount"],
        cgst: json["Cgst"],
        sgst: json["Sgst"],
        totalAmount: json["TotalAmount"],
        paymentAdvance: json["PaymentAdvance"],
        pendingAmount: json["PendingAmount"],
        deliveryDate: json["DeliveryDate"] == null ? null : DateTime.parse(json["DeliveryDate"]),
        alternationDate: json["AlternationDate"] == null ? null : DateTime.parse(json["AlternationDate"]),
        invoice: json["Invoice"],
        measurements: json["Measurements"],
        stylesAndFabrics: json["StylesAndFabrics"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "PickupFromStore": pickupFromStore,
        "DeliveryAddress": deliveryAddress,
        "DeliveryCoast": deliveryCoast,
        "Coupon": coupon,
        "SubTotal": subTotal,
        "DeliveryCharges": deliveryCharges,
        "CouponAmount": couponAmount,
        "Cgst": cgst,
        "Sgst": sgst,
        "TotalAmount": totalAmount,
        "PaymentAdvance": paymentAdvance,
        "PendingAmount": pendingAmount,
        "DeliveryDate": deliveryDate?.toIso8601String(),
        "AlternationDate": alternationDate?.toIso8601String(),
        "Invoice": invoice,
        "Measurements": measurements,
        "StylesAndFabrics": stylesAndFabrics,
        "_id": id,
    };
}

class CustomersSection {
    String? customerName;
    String? gender;
    String? email;
    String? phoneNumber;
    String? dateOfBirth;
    String? country;
    bool? gstTreatment;
    dynamic business;
    String? gstIn;
    String? invoiceNumber;
    DateTime? invoiceDate;
    String? shippingAddress;
    String? billingAddress;
    String? placeOfSupply;
    bool? urgentOrder;
    String? id;

    CustomersSection({
        this.customerName,
        this.gender,
        this.email,
        this.phoneNumber,
        this.dateOfBirth,
        this.country,
        this.gstTreatment,
        this.business,
        this.gstIn,
        this.invoiceNumber,
        this.invoiceDate,
        this.shippingAddress,
        this.billingAddress,
        this.placeOfSupply,
        this.urgentOrder,
        this.id,
    });

    factory CustomersSection.fromRawJson(String str) => CustomersSection.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CustomersSection.fromJson(Map<String, dynamic> json) => CustomersSection(
        customerName: json["customerName"],
        gender: json["gender"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty ? null :json["dateOfBirth"],
        country: json["country"],
        gstTreatment: json["GstTreatment"],
        business: json["Business"],
        gstIn: json["GstIn"],
        invoiceNumber: json["InvoiceNumber"],
        invoiceDate: json["InvoiceDate"] == null ? null : DateTime.parse(json["InvoiceDate"]),
        shippingAddress: json["ShippingAddress"],
        billingAddress: json["BillingAddress"],
        placeOfSupply: json["placeOfSupply"],
        urgentOrder: json["UrgentOrder"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "customerName": customerName,
        "gender": gender,
        "email": email,
        "phoneNumber": phoneNumber,
        "dateOfBirth": dateOfBirth,
        "country": country,
        "GstTreatment": gstTreatment,
        "Business": business,
        "GstIn": gstIn,
        "InvoiceNumber": invoiceNumber,
        "InvoiceDate": invoiceDate?.toIso8601String(),
        "ShippingAddress": shippingAddress,
        "BillingAddress": billingAddress,
        "placeOfSupply": placeOfSupply,
        "UrgentOrder": urgentOrder,
        "_id": id,
    };
}

class OrderSection {
    CustomizedProduct? customizedProduct;
    String? id;
    List<dynamic>? readymadeAccessories;

    OrderSection({
        this.customizedProduct,
        this.id,
        this.readymadeAccessories,
    });

    factory OrderSection.fromRawJson(String str) => OrderSection.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory OrderSection.fromJson(Map<String, dynamic> json) => OrderSection(
        customizedProduct: json["CustomizedProduct"] == null ? null : CustomizedProduct.fromJson(json["CustomizedProduct"]),
        id: json["_id"],
        readymadeAccessories: json["ReadymadeAccessories"] == null ? [] : List<dynamic>.from(json["ReadymadeAccessories"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "CustomizedProduct": customizedProduct?.toJson(),
        "_id": id,
        "ReadymadeAccessories": readymadeAccessories == null ? [] : List<dynamic>.from(readymadeAccessories!.map((x) => x)),
    };
}

class CustomizedProduct {
    String? productId;

    CustomizedProduct({
        this.productId,
    });

    factory CustomizedProduct.fromRawJson(String str) => CustomizedProduct.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CustomizedProduct.fromJson(Map<String, dynamic> json) => CustomizedProduct(
        productId: json["productId"],
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
    };
}

class ContrastsData {
    String? productId;
    String? name;
    List<ContrastsDataCategory>? categories;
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

    ContrastsData({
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

    factory ContrastsData.fromRawJson(String str) => ContrastsData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ContrastsData.fromJson(Map<String, dynamic> json) => ContrastsData(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null ? [] : List<ContrastsDataCategory>.from(json["categories"]!.map((x) => ContrastsDataCategory.fromJson(x))),
        defaultButton: json["DefaultButton"] == null ? null: json["DefaultButton"].toString(),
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

class ContrastsDataCategory {
    String? name;
    List<PurpleStyle>? styles;
    String? id;

    ContrastsDataCategory({
        this.name,
        this.styles,
        this.id,
    });

    factory ContrastsDataCategory.fromRawJson(String str) => ContrastsDataCategory.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ContrastsDataCategory.fromJson(Map<String, dynamic> json) => ContrastsDataCategory(
        name: json["name"],
        styles: json["styles"] == null ? [] : List<PurpleStyle>.from(json["styles"]!.map((x) => PurpleStyle.fromJson(x))),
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

class Data {
    String? productId;
    String? name;
    List<Mesurment>? mesurments;
    String? id;
    List<SpecialInstruction>? specialInstructions;

    Data({
        this.productId,
        this.name,
        this.mesurments,
        this.id,
        this.specialInstructions,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null ? [] : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
        specialInstructions: json["specialInstructions"] == null ? [] : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
        "specialInstructions": specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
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

class SpecialInstruction {
    List<String>? instructionPhoto;
    List<String>? instructionNotes;
    List<String>? instructionVoice;
    List<dynamic>? instructionHandNotes;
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
        instructionPhoto: json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes: json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice: json["instructionVoice"] == null ? [] : List<String>.from(json["instructionVoice"]!.map((x) => x)),
        instructionHandNotes: json["instructionHandNotes"] == null ? [] : List<dynamic>.from(json["instructionHandNotes"]!.map((x) => x)),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "instructionPhoto": instructionPhoto == null ? [] : List<dynamic>.from(instructionPhoto!.map((x) => x)),
        "instructionNotes": instructionNotes == null ? [] : List<dynamic>.from(instructionNotes!.map((x) => x)),
        "instructionVoice": instructionVoice == null ? [] : List<dynamic>.from(instructionVoice!.map((x) => x)),
        "instructionHandNotes": instructionHandNotes == null ? [] : List<dynamic>.from(instructionHandNotes!.map((x) => x)),
        "_id": id,
    };
}

class ProductData {
    String? name;
    String? productNumber;
    List<ProductDataCategory>? categories;
    String? fabricImage;
    dynamic customerOwnFabricImage;
    String? fabricName;
    String? fabricMaterial;
    int? fabricQuantity;
    String? quantityType;
    String? fabDashNumber;
    String? id;

    ProductData({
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
        this.id,
    });

    factory ProductData.fromRawJson(String str) => ProductData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
        name: json["name"],
        productNumber: json["productNumber"],
        categories: json["categories"] == null ? [] : List<ProductDataCategory>.from(json["categories"]!.map((x) => ProductDataCategory.fromJson(x))),
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"],
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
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
        "_id": id,
    };
}

class ProductDataCategory {
    String? name;
    List<FluffyStyle>? styles;
    String? id;

    ProductDataCategory({
        this.name,
        this.styles,
        this.id,
    });

    factory ProductDataCategory.fromRawJson(String str) => ProductDataCategory.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductDataCategory.fromJson(Map<String, dynamic> json) => ProductDataCategory(
        name: json["name"],
        styles: json["styles"] == null ? [] : List<FluffyStyle>.from(json["styles"]!.map((x) => FluffyStyle.fromJson(x))),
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

class QuickOrderStatusOrder {
    String? id;
    String? storeId;
    String? customerId;
    String? productId;
    bool? status;
    bool? activeStatus;
    List<Aligned>? aligned;
    List<dynamic>? notAssignedProductIds;
    List<CutterStatus>? cutterStatus;
    List<dynamic>? mastertailorStatus;
    List<dynamic>? stitchingStatus;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    String? measurementId;
    String? specialIntructionId;
    String? constrastId;
    String? billInvoiceId;
    String? markedStatus;
    String? orderNumber;

    QuickOrderStatusOrder({
        this.id,
        this.storeId,
        this.customerId,
        this.productId,
        this.status,
        this.activeStatus,
        this.aligned,
        this.notAssignedProductIds,
        this.cutterStatus,
        this.mastertailorStatus,
        this.stitchingStatus,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.measurementId,
        this.specialIntructionId,
        this.constrastId,
        this.billInvoiceId,
        this.markedStatus,
        this.orderNumber,
    });

    factory QuickOrderStatusOrder.fromRawJson(String str) => QuickOrderStatusOrder.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory QuickOrderStatusOrder.fromJson(Map<String, dynamic> json) => QuickOrderStatusOrder(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null ? [] : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<CutterStatus>.from(json["cutterStatus"]!.map((x) => CutterStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
        specialIntructionId: json["specialIntructionID"],
        constrastId: json["constrastID"],
        billInvoiceId: json["billInvoiceID"],
        markedStatus: json["markedStatus"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "status": status,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "specialIntructionID": specialIntructionId,
        "constrastID": constrastId,
        "billInvoiceID": billInvoiceId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
    };
}

class Aligned {
    String? productId;
    String? alignedTo;
    String? workerName;
    bool? alignedStatus;
    String? id;

    Aligned({
        this.productId,
        this.alignedTo,
        this.workerName,
        this.alignedStatus,
        this.id,
    });

    factory Aligned.fromRawJson(String str) => Aligned.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Aligned.fromJson(Map<String, dynamic> json) => Aligned(
        productId: json["productId"],
        alignedTo: json["alignedTo"],
        workerName: json["workerName"],
        alignedStatus: json["alignedStatus"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
        "alignedTo": alignedTo,
        "workerName": workerName,
        "alignedStatus": alignedStatus,
        "_id": id,
    };
}

class CutterStatus {
    String? status;
    String? workerId;
    String? workerName;
    String? productId;
    bool? problem;
    DateTime? timmer;
    String? id;

    CutterStatus({
        this.status,
        this.workerId,
        this.workerName,
        this.productId,
        this.problem,
        this.timmer,
        this.id,
    });

    factory CutterStatus.fromRawJson(String str) => CutterStatus.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CutterStatus.fromJson(Map<String, dynamic> json) => CutterStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"] == null ? null : DateTime.parse(json["timmer"]),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
    };
}

class WorkerInfo {
    String? storeId;
    bool? orderStatus;
    String? productId;
    bool? problem;
    String? role;
    String? workerId;
    String? type;

    WorkerInfo({
        this.storeId,
        this.orderStatus,
        this.productId,
        this.problem,
        this.role,
        this.workerId,
        this.type,
    });

    factory WorkerInfo.fromRawJson(String str) => WorkerInfo.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory WorkerInfo.fromJson(Map<String, dynamic> json) => WorkerInfo(
        storeId: json["storeId"],
        orderStatus: json["orderStatus"],
        productId: json["productId"],
        problem: json["problem"],
        role: json["role"],
        workerId: json["workerId"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "orderStatus": orderStatus,
        "productId": productId,
        "problem": problem,
        "role": role,
        "workerId": workerId,
        "type": type,
    };
}

class ShowingResult {
    int? from;
    int? to;

    ShowingResult({
        this.from,
        this.to,
    });

    factory ShowingResult.fromRawJson(String str) => ShowingResult.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
    );

    Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
    };
}
