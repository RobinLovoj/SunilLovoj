import 'dart:convert';

class OrderDetailsModel {
  bool? success;
  String? message;
  List<CustomerOrderDetailData>? customerDetails;

  OrderDetailsModel({
    this.success,
    this.message,
    this.customerDetails,
  });

  factory OrderDetailsModel.fromRawJson(String str) => OrderDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) => OrderDetailsModel(
        success: json["success"],
        message: json["message"],
        customerDetails: json["customerDetails"] == null
            ? []
            : List<CustomerOrderDetailData>.from(
                json["customerDetails"]!.map((x) => CustomerOrderDetailData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "customerDetails": customerDetails == null ? [] : List<dynamic>.from(customerDetails!.map((x) => x.toJson())),
      };
}

class CustomerOrderDetailData {
  String? id;
  DateTime? createdAt;
  List<CustomerOrderProductDatum>? productData;
  List<CustomerOrderDatum>? measurementData;
  List<CustomerOrderDatum>? specialInstructionData;
  List<CustomerOrderContrastDatum>? contrastData;
  List<CustomerOrderReadymadeProductDatum>? readymadeProductData;
  List<dynamic>? readymadeAccessoriesData;
  CustomerOrderQuickOrderStatus? quickOrderStatus;
  List<CustomerOrderBillingDatum>? billingData;
  List<CustomerOrderCustomerDatum>? customerData;

  CustomerOrderDetailData({
    this.id,
    this.createdAt,
    this.productData,
    this.measurementData,
    this.specialInstructionData,
    this.contrastData,
    this.readymadeProductData,
    this.readymadeAccessoriesData,
    this.quickOrderStatus,
    this.billingData,
    this.customerData,
  });

  factory CustomerOrderDetailData.fromRawJson(String str) => CustomerOrderDetailData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderDetailData.fromJson(Map<String, dynamic> json) => CustomerOrderDetailData(
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        productData: json["productData"] == null
            ? []
            : List<CustomerOrderProductDatum>.from(
                json["productData"]!.map((x) => CustomerOrderProductDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<CustomerOrderDatum>.from(json["measurementData"]!.map((x) => CustomerOrderDatum.fromJson(x))),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<CustomerOrderDatum>.from(json["specialInstructionData"]!.map((x) => CustomerOrderDatum.fromJson(x))),
        contrastData: json["contrastData"] == null
            ? []
            : List<CustomerOrderContrastDatum>.from(
                json["contrastData"]!.map((x) => CustomerOrderContrastDatum.fromJson(x))),
        readymadeProductData: json["readymadeProductData"] == null
            ? []
            : List<CustomerOrderReadymadeProductDatum>.from(
                json["readymadeProductData"]!.map((x) => CustomerOrderReadymadeProductDatum.fromJson(x))),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<dynamic>.from(json["readymadeAccessoriesData"]!.map((x) => x)),
        quickOrderStatus:
            json["quickOrderStatus"] == null ? null : CustomerOrderQuickOrderStatus.fromJson(json["quickOrderStatus"]),
        billingData: json["billingData"] == null
            ? []
            : List<CustomerOrderBillingDatum>.from(
                json["billingData"]!.map((x) => CustomerOrderBillingDatum.fromJson(x))),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerOrderCustomerDatum>.from(
                json["customerData"]!.map((x) => CustomerOrderCustomerDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "measurementData": measurementData == null ? [] : List<dynamic>.from(measurementData!.map((x) => x.toJson())),
        "specialInstructionData":
            specialInstructionData == null ? [] : List<dynamic>.from(specialInstructionData!.map((x) => x.toJson())),
        "contrastData": contrastData == null ? [] : List<dynamic>.from(contrastData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x)),
        "readymadeAccessoriesData":
            readymadeAccessoriesData == null ? [] : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x)),
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
      };
}

class CustomerOrderBillingDatum {
  String? id;
  String? storeId;
  String? customerId;
  List<CustomersSection>? customersSection;
  List<OrderSection>? orderSection;
  List<CoastSection>? coastSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  CustomerOrderBillingDatum({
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

  factory CustomerOrderBillingDatum.fromRawJson(String str) => CustomerOrderBillingDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderBillingDatum.fromJson(Map<String, dynamic> json) => CustomerOrderBillingDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        customersSection: json["CustomersSection"] == null
            ? []
            : List<CustomersSection>.from(json["CustomersSection"]!.map((x) => CustomersSection.fromJson(x))),
        orderSection: json["OrderSection"] == null
            ? []
            : List<OrderSection>.from(json["OrderSection"]!.map((x) => OrderSection.fromJson(x))),
        coastSection: json["CoastSection"] == null
            ? []
            : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "CustomersSection":
            customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x.toJson())),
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
  String? deliveryCoast;
  String? coupon;
  String? subTotal;
  String? deliveryCharges;
  String? couponAmount;
  String? cgst;
  String? sgst;
  String? totalAmount;
  String? paymentAdvance;
  String? pendingAmount;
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
        deliveryCoast: json["DeliveryCoast"] != null ? json["DeliveryCoast"].toString() : null,
        coupon: json["Coupon"] != null ? json["Coupon"].toString() : null,
        subTotal: json["SubTotal"] != null ? json["SubTotal"].toString() : null,
        deliveryCharges: json["DeliveryCharges"] != null ? json["DeliveryCharges"].toString() : null,
        couponAmount: json["CouponAmount"] != null ? json["CouponAmount"].toString() : null,
        cgst: json["Cgst"] != null ? json["Cgst"].toString() : null,
        sgst: json["Sgst"] != null ? json["Sgst"].toString() : null,
        totalAmount: json["TotalAmount"] != null ? json["TotalAmount"].toString() : null,
        paymentAdvance: json["PaymentAdvance"] != null ? json["PaymentAdvance"].toString() : null,
        pendingAmount: json["PendingAmount"] != null ? json["PendingAmount"].toString() : null,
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
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty
            ? null
            : json["dateOfBirth"].toString(),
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
        customizedProduct:
            json["CustomizedProduct"] == null ? null : CustomizedProduct.fromJson(json["CustomizedProduct"]),
        id: json["_id"],
        readymadeAccessories:
            json["ReadymadeAccessories"] == null ? [] : List<dynamic>.from(json["ReadymadeAccessories"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "CustomizedProduct": customizedProduct?.toJson(),
        "_id": id,
        "ReadymadeAccessories":
            readymadeAccessories == null ? [] : List<dynamic>.from(readymadeAccessories!.map((x) => x)),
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

class CustomerOrderContrastDatum {
  List<ContrastDatumProduct>? products;

  CustomerOrderContrastDatum({
    this.products,
  });

  factory CustomerOrderContrastDatum.fromRawJson(String str) => CustomerOrderContrastDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderContrastDatum.fromJson(Map<String, dynamic> json) => CustomerOrderContrastDatum(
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

class CustomerOrderCustomerDatum {
  String? id;
  String? storeId;
  String? customerName;
  String? gender;
  DateTime? dateOfBirth;
  String? country;
  String? phoneNumber;
  String? alternatePhoneNumber;
  String? email;
  String? address;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? customerFront;
  String? customerBack;
  String? customerSide;

  CustomerOrderCustomerDatum({
    this.id,
    this.storeId,
    this.customerName,
    this.gender,
    this.dateOfBirth,
    this.country,
    this.phoneNumber,
    this.alternatePhoneNumber,
    this.email,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.customerFront,
    this.customerBack,
    this.customerSide,
  });

  factory CustomerOrderCustomerDatum.fromRawJson(String str) => CustomerOrderCustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderCustomerDatum.fromJson(Map<String, dynamic> json) => CustomerOrderCustomerDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null ? null : DateTime.parse(json["dateOfBirth"]),
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        customerFront: json["customerFront"],
        customerBack: json["customerBack"],
        customerSide: json["customerSide"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerName": customerName,
        "gender": gender,
        "dateOfBirth":
            "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
        "country": country,
        "phoneNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "address": address,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
      };
}

class CustomerOrderDatum {
  List<MeasurementDatumProduct>? products;

  CustomerOrderDatum({
    this.products,
  });

  factory CustomerOrderDatum.fromRawJson(String str) => CustomerOrderDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderDatum.fromJson(Map<String, dynamic> json) => CustomerOrderDatum(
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
  List<SpecialInstruction>? specialInstructions;

  MeasurementDatumProduct({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
    this.specialInstructions,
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
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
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
        instructionPhoto:
            json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes:
            json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice:
            json["instructionVoice"] == null ? [] : List<String>.from(json["instructionVoice"]!.map((x) => x)),
        instructionHandNotes:
            json["instructionHandNotes"] == null ? [] : List<dynamic>.from(json["instructionHandNotes"]!.map((x) => x)),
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

class CustomerOrderProductDatum {
  List<ProductDatumProduct>? product;

  CustomerOrderProductDatum({
    this.product,
  });

  factory CustomerOrderProductDatum.fromRawJson(String str) => CustomerOrderProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderProductDatum.fromJson(Map<String, dynamic> json) => CustomerOrderProductDatum(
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
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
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
        fabricQuantity: json["fabricQuantity"]?.toDouble(),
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

class CustomerOrderQuickOrderStatus {
  String? storeId;
  String? orderNumber;
  bool? status;
  String? markedStatus;

  CustomerOrderQuickOrderStatus({
    this.storeId,
    this.orderNumber,
    this.status,
    this.markedStatus,
  });

  factory CustomerOrderQuickOrderStatus.fromRawJson(String str) =>
      CustomerOrderQuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderQuickOrderStatus.fromJson(Map<String, dynamic> json) => CustomerOrderQuickOrderStatus(
        storeId: json["storeID"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        status: json["status"],
        markedStatus: json["markedStatus"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "orderNumber": orderNumber,
        "status": status,
        "markedStatus": markedStatus,
      };
}

class CustomerOrderReadymadeProductDatum {
  List<ReadymadeProductDatumProduct>? products;

  CustomerOrderReadymadeProductDatum({
    this.products,
  });

  factory CustomerOrderReadymadeProductDatum.fromRawJson(String str) =>
      CustomerOrderReadymadeProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerOrderReadymadeProductDatum.fromJson(Map<String, dynamic> json) => CustomerOrderReadymadeProductDatum(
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
  int? productPrice;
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
        productImage: json["productImage"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"],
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
