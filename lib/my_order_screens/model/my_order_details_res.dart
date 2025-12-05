import 'dart:convert';

DateTime? _parseDateFlex(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is int) {
    if (value > 1000000000000) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    if (value > 1000000000) {
      return DateTime.fromMillisecondsSinceEpoch(value * 1000);
    }
    return DateTime.fromMillisecondsSinceEpoch(value);
  }
  final s = value.toString().trim();
  if (s.isEmpty) return null;
  final parsed = DateTime.tryParse(s);
  if (parsed != null) return parsed;
  final s2 = s.replaceAll('/', '-');
  final parsed2 = DateTime.tryParse(s2);
  if (parsed2 != null) return parsed2;
  final m = RegExp(r'^(\d{2})[-/](\d{2})[-/](\d{4})$').firstMatch(s);
  if (m != null) {
    final day = m.group(1);
    final month = m.group(2);
    final year = m.group(3);
    return DateTime.tryParse('$year-$month-$day');
  }
  return null;
}

class MyOrderDetailsModel {
  final bool? success;
  final String? message;
  final List<B2BOrder>? b2BOrder;

  MyOrderDetailsModel({
    this.success,
    this.message,
    this.b2BOrder,
  });

  factory MyOrderDetailsModel.fromRawJson(String str) => MyOrderDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderDetailsModel.fromJson(Map<String, dynamic> json) => MyOrderDetailsModel(
        success: json["success"],
        message: json["message"],
        b2BOrder:
            json["b2b_order"] == null ? [] : List<B2BOrder>.from(json["b2b_order"]!.map((x) => B2BOrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "b2b_order": b2BOrder == null ? [] : List<dynamic>.from(b2BOrder!.map((x) => x.toJson())),
      };
}

class B2BOrder {
  final String? id;
  final String? createdAt;
  final List<ProductDatum>? productData;
  final List<MeasuremenntDatum>? measurementData;
  final List<dynamic>? contrastData;
  final List<SpecialInstructionTionDatum>? specialInstructionData;
  final List<ReadymadeProductDatum>? readymadeProductData;
  final List<ReadymadeAccessoriesDatum>? readymadeAccessoriesData;
  final List<ProducAltreationtDatum>? producAltreationtData;
  final List<MeasuremenntDatum>? measuremenAltreationtData;
  final List<SpecialInstructionTionDatum>? specialInstructionAltreationData;
  final QuickOrderStatus? quickOrderStatus;
  final List<BillingDatum>? billingData;
  final String? billInvoiceId;
  final List<CustomerDatum>? customerData;
  final List<dynamic>? disputed;

  B2BOrder({
    this.id,
    this.createdAt,
    this.productData,
    this.measurementData,
    this.contrastData,
    this.specialInstructionData,
    this.readymadeProductData,
    this.readymadeAccessoriesData,
    this.producAltreationtData,
    this.measuremenAltreationtData,
    this.specialInstructionAltreationData,
    this.quickOrderStatus,
    this.billingData,
    this.billInvoiceId,
    this.customerData,
    this.disputed,
  });

  factory B2BOrder.fromRawJson(String str) => B2BOrder.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory B2BOrder.fromJson(Map<String, dynamic> json) => B2BOrder(
        id: json["_id"],
        createdAt: json["createdAt"],
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<MeasuremenntDatum>.from(json["measurementData"]!.map((x) => MeasuremenntDatum.fromJson(x))),
        contrastData: json["contrastData"] == null ? [] : List<dynamic>.from(json["contrastData"]!.map((x) => x)),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<SpecialInstructionTionDatum>.from(
                json["specialInstructionData"]!.map((x) => SpecialInstructionTionDatum.fromJson(x))),
        readymadeProductData: json["readymadeProductData"] == null
            ? []
            : List<ReadymadeProductDatum>.from(
                json["readymadeProductData"]!.map((x) => ReadymadeProductDatum.fromJson(x))),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<ReadymadeAccessoriesDatum>.from(
                json["readymadeAccessoriesData"]!.map((x) => ReadymadeAccessoriesDatum.fromJson(x))),
        producAltreationtData: json["producAltreationtData"] == null
            ? []
            : List<ProducAltreationtDatum>.from(
                json["producAltreationtData"]!.map((x) => ProducAltreationtDatum.fromJson(x))),
        measuremenAltreationtData: json["measuremenAltreationtData"] == null
            ? []
            : List<MeasuremenntDatum>.from(
                json["measuremenAltreationtData"]!.map((x) => MeasuremenntDatum.fromJson(x))),
        specialInstructionAltreationData: json["specialInstructionAltreationData"] == null
            ? []
            : List<SpecialInstructionTionDatum>.from(
                json["specialInstructionAltreationData"]!.map((x) => SpecialInstructionTionDatum.fromJson(x))),
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        billingData: json["billingData"] == null
            ? []
            : List<BillingDatum>.from(json["billingData"]!.map((x) => BillingDatum.fromJson(x))),
        billInvoiceId: json["billInvoiceID"],
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
        disputed: json["disputed"] == null ? [] : List<dynamic>.from(json["disputed"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt,
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "measurementData": measurementData == null ? [] : List<dynamic>.from(measurementData!.map((x) => x.toJson())),
        "contrastData": contrastData == null ? [] : List<dynamic>.from(contrastData!.map((x) => x)),
        "specialInstructionData":
            specialInstructionData == null ? [] : List<dynamic>.from(specialInstructionData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x.toJson())),
        "readymadeAccessoriesData": readymadeAccessoriesData == null
            ? []
            : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x.toJson())),
        "producAltreationtData":
            producAltreationtData == null ? [] : List<dynamic>.from(producAltreationtData!.map((x) => x.toJson())),
        "measuremenAltreationtData": measuremenAltreationtData == null
            ? []
            : List<dynamic>.from(measuremenAltreationtData!.map((x) => x.toJson())),
        "specialInstructionAltreationData": specialInstructionAltreationData == null
            ? []
            : List<dynamic>.from(specialInstructionAltreationData!.map((x) => x.toJson())),
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "billInvoiceID": billInvoiceId,
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
        "disputed": disputed == null ? [] : List<dynamic>.from(disputed!.map((x) => x)),
      };
}

class ReadymadeAccessoriesDatum {
  final List<ReadyMadeAccessory>? accessories;

  ReadymadeAccessoriesDatum({
    this.accessories,
  });

  factory ReadymadeAccessoriesDatum.fromRawJson(String str) => ReadymadeAccessoriesDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeAccessoriesDatum.fromJson(Map<String, dynamic> json) => ReadymadeAccessoriesDatum(
        accessories: json["accessories"] == null
            ? []
            : List<ReadyMadeAccessory>.from(json["accessories"]!.map((x) => ReadyMadeAccessory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "accessories": accessories == null ? [] : List<dynamic>.from(accessories!.map((x) => x.toJson())),
      };
}

class ReadyMadeAccessory {
  final String? gender;
  final String? accessoriesName;
  final String? accessoriesNumber;
  final String? accessoriesPrice;
  final String? readymadeAccessoriesImage;
  final int? quantity;
  final String? id;

  ReadyMadeAccessory({
    this.gender,
    this.accessoriesName,
    this.accessoriesNumber,
    this.accessoriesPrice,
    this.readymadeAccessoriesImage,
    this.quantity,
    this.id,
  });

  factory ReadyMadeAccessory.fromRawJson(String str) => ReadyMadeAccessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeAccessory.fromJson(Map<String, dynamic> json) => ReadyMadeAccessory(
        gender: json["gender"],
        accessoriesName: json["accessoriesName"],
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"] == null ? null : json["accessoriesPrice"].toString(),
        readymadeAccessoriesImage: json["ReadymadeAccessoriesImage"],
        quantity: json["Quantity"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "accessoriesName": accessoriesName,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "ReadymadeAccessoriesImage": readymadeAccessoriesImage,
        "Quantity": quantity,
        "_id": id,
      };
}

class ReadymadeProductDatum {
  final List<ReadymadeProductDatumProduct>? products;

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
  final String? gender;
  final String? productName;
  final String? productNumber;
  final String? productPrice;
  final String? readymadeProductImage;
  final ReadymadeSize? size;
  final String? id;

  ReadymadeProductDatumProduct({
    this.gender,
    this.productName,
    this.productNumber,
    this.productPrice,
    this.readymadeProductImage,
    this.size,
    this.id,
  });

  factory ReadymadeProductDatumProduct.fromRawJson(String str) =>
      ReadymadeProductDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProductDatumProduct.fromJson(Map<String, dynamic> json) => ReadymadeProductDatumProduct(
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"] == null ? null : json["productPrice"].toString(),
        readymadeProductImage: json["ReadymadeProductImage"],
        size: json["Size"] == null ? null : ReadymadeSize.fromJson(json["Size"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "ReadymadeProductImage": readymadeProductImage,
        "Size": size?.toJson(),
        "_id": id,
      };
}

class ReadymadeSize {
  final int? xs;
  final int? s;
  final int? m;
  final int? l;
  final int? xl;
  final int? xxl;
  final int? xxxl;
  final String? id;

  ReadymadeSize({
    this.xs,
    this.s,
    this.m,
    this.l,
    this.xl,
    this.xxl,
    this.xxxl,
    this.id,
  });

  factory ReadymadeSize.fromRawJson(String str) => ReadymadeSize.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeSize.fromJson(Map<String, dynamic> json) => ReadymadeSize(
        xs: json["xs"],
        s: json["s"],
        m: json["m"],
        l: json["l"],
        xl: json["xl"],
        xxl: json["xxl"],
        xxxl: json["xxxl"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xs": xs,
        "s": s,
        "m": m,
        "l": l,
        "xl": xl,
        "xxl": xxl,
        "xxxl": xxxl,
        "_id": id,
      };
}

class BillingDatum {
  final String? id;
  final String? storeId;
  final String? customerId;
  final List<CustomersSection>? customersSection;
  final List<OrderSection>? orderSection;
  final List<ProductSection>? productSection;
  final List<CoastSection>? coastSection;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  BillingDatum({
    this.id,
    this.storeId,
    this.customerId,
    this.customersSection,
    this.orderSection,
    this.productSection,
    this.coastSection,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory BillingDatum.fromRawJson(String str) => BillingDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillingDatum.fromJson(Map<String, dynamic> json) => BillingDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        customersSection: json["CustomersSection"] == null
            ? []
            : List<CustomersSection>.from(json["CustomersSection"]!.map((x) => CustomersSection.fromJson(x))),
        orderSection: json["OrderSection"] == null
            ? []
            : List<OrderSection>.from(json["OrderSection"]!.map((x) => OrderSection.fromJson(x))),
        productSection: json["ProductSection"] == null
            ? []
            : List<ProductSection>.from(json["ProductSection"]!.map((x) => ProductSection.fromJson(x))),
        coastSection: json["CoastSection"] == null
            ? []
            : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "CustomersSection":
            customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x.toJson())),
        "OrderSection": orderSection == null ? [] : List<dynamic>.from(orderSection!.map((x) => x.toJson())),
        "ProductSection": productSection == null ? [] : List<dynamic>.from(productSection!.map((x) => x.toJson())),
        "CoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}

class CoastSection {
  final bool? pickupFromStore;
  final bool? deliveryAddress;
  final String? deliveryCoast;
  final String? coupon;
  final String? subTotal;
  final String? deliveryCharges;
  final String? couponAmount;
  final String? cgst;
  final String? sgst;
  final String? totalAmount;
  final String? paymentAdvance;
  final String? pendingAmount;
  final String? deliveryDate;
  final String? alternationDate;
  final bool? invoice;
  final bool? measurements;
  final bool? stylesAndFabrics;
  final String? id;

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
        deliveryCoast: json["DeliveryCoast"] == null ? null : json["DeliveryCoast"].toString(),
        coupon: json["Coupon"] == null ? null : json["Coupon"].toString(),
        subTotal: json["SubTotal"] == null ? null : json["SubTotal"].toString(),
        deliveryCharges: json["DeliveryCharges"] == null ? null : json["DeliveryCharges"].toString(),
        couponAmount: json["CouponAmount"] == null ? null : json["CouponAmount"].toString(),
        cgst: json["Cgst"] == null ? null : json["Cgst"].toString(),
        sgst: json["Sgst"] == null ? null : json["Sgst"].toString(),
        totalAmount: json["TotalAmount"] == null ? null : json["TotalAmount"].toString(),
        paymentAdvance: json["PaymentAdvance"] == null ? null : json["PaymentAdvance"].toString(),
        pendingAmount: json["PendingAmount"] == null ? null : json["PendingAmount"].toString(),
        deliveryDate: json["DeliveryDate"],
        alternationDate: json["AlternationDate"],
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
        "DeliveryDate": deliveryDate,
        "AlternationDate": alternationDate,
        "Invoice": invoice,
        "Measurements": measurements,
        "StylesAndFabrics": stylesAndFabrics,
        "_id": id,
      };
}

class CustomersSection {
  final String? customerName;
  final String? gender;
  final String? email;
  final String? phoneNumber;
  final DateTime? dateOfBirth;
  final String? country;
  final bool? gstTreatment;
  final dynamic business;
  final String? gstIn;
  final dynamic invoiceNumber;
  final String? invoiceDate;
  final String? shippingAddress;
  final String? billingAddress;
  final String? placeOfSupply;
  final bool? urgentOrder;
  final String? id;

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
        dateOfBirth: _parseDateFlex(json["dateOfBirth"]),
        country: json["country"],
        gstTreatment: json["GstTreatment"],
        business: json["Business"],
        gstIn: json["GstIn"],
        invoiceNumber: json["InvoiceNumber"],
        invoiceDate: json["InvoiceDate"],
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
        "dateOfBirth": dateOfBirth != null
            ? "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}"
            : null,
        "country": country,
        "GstTreatment": gstTreatment,
        "Business": business,
        "GstIn": gstIn,
        "InvoiceNumber": invoiceNumber,
        "InvoiceDate": invoiceDate,
        "ShippingAddress": shippingAddress,
        "BillingAddress": billingAddress,
        "placeOfSupply": placeOfSupply,
        "UrgentOrder": urgentOrder,
        "_id": id,
      };
}

class OrderSection {
  final CustomizedProduct? customizedProduct;
  final String? id;
  final List<dynamic>? readymadeAccessories;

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
  final String? productId;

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

class ProductSection {
  final String? productId;
  final int? quantity;
  final int? cgst;
  final int? sgst;
  final int? igst;
  final int? price;
  final PriceBreakup? priceBreakup;
  final String? id;

  ProductSection({
    this.productId,
    this.quantity,
    this.cgst,
    this.sgst,
    this.igst,
    this.price,
    this.priceBreakup,
    this.id,
  });

  factory ProductSection.fromRawJson(String str) => ProductSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSection.fromJson(Map<String, dynamic> json) => ProductSection(
        productId: json["product_id"],
        quantity: json["quantity"] is int ? json["quantity"] : (json["quantity"] is double ? json["quantity"].toInt() : null),
        cgst: json["cgst"] is int ? json["cgst"] : (json["cgst"] is double ? json["cgst"].toInt() : null),
        sgst: json["sgst"] is int ? json["sgst"] : (json["sgst"] is double ? json["sgst"].toInt() : null),
        igst: json["igst"] is int ? json["igst"] : (json["igst"] is double ? json["igst"].toInt() : null),
        price: json["price"] is int ? json["price"] : (json["price"] is double ? json["price"].toInt() : null),
        priceBreakup: json["price_breakup"] == null ? null : PriceBreakup.fromJson(json["price_breakup"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "quantity": quantity,
        "cgst": cgst,
        "sgst": sgst,
        "igst": igst,
        "price": price,
        "price_breakup": priceBreakup?.toJson(),
        "_id": id,
      };
}

class PriceBreakup {
  final int? fabricPrice;
  final int? makingCharges;
  final int? trimsPrice;
  final List<dynamic>? additionalPrice;

  PriceBreakup({
    this.fabricPrice,
    this.makingCharges,
    this.trimsPrice,
    this.additionalPrice,
  });

  factory PriceBreakup.fromRawJson(String str) => PriceBreakup.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PriceBreakup.fromJson(Map<String, dynamic> json) => PriceBreakup(
        fabricPrice: json["fabric_price"],
        makingCharges: json["making_charges"],
        trimsPrice: json["trims_price"],
        additionalPrice:
            json["additional_price"] == null ? [] : List<dynamic>.from(json["additional_price"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "fabric_price": fabricPrice,
        "making_charges": makingCharges,
        "trims_price": trimsPrice,
        "additional_price": additionalPrice == null ? [] : List<dynamic>.from(additionalPrice!.map((x) => x)),
      };
}

class CustomerDatum {
  final String? id;
  final String? storeId;
  final String? customerName;
  final String? gender;
  final String? dateOfBirth;
  final String? country;
  final String? phoneNumber;
  final String? alternatePhoneNumber;
  final String? email;
  final String? address;
  final String? createdAt;
  final String? updatedAt;
  final int? v;
  final String? customerFront;
  final String? customerBack;
  final String? customerSide;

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
    this.address,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.customerFront,
    this.customerBack,
    this.customerSide,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null ? null : json["dateOfBirth"].toString(),
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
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
        "dateOfBirth": dateOfBirth,
        "country": country,
        "phoneNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "address": address,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
      };
}

class MeasuremenntDatum {
  final List<MeasuremenAltreationtDatumProduct>? products;

  MeasuremenntDatum({
    this.products,
  });

  factory MeasuremenntDatum.fromRawJson(String str) => MeasuremenntDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasuremenntDatum.fromJson(Map<String, dynamic> json) => MeasuremenntDatum(
        products: json["products"] == null
            ? []
            : List<MeasuremenAltreationtDatumProduct>.from(
                json["products"]!.map((x) => MeasuremenAltreationtDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class MeasuremenAltreationtDatumProduct {
  final String? productId;
  final List<String>? measurmentVoiceRecording;
  final String? measurmentSizePreference;
  final String? name;
  final List<ProductMesurment>? mesurments;
  final String? id;

  MeasuremenAltreationtDatumProduct({
    this.productId,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
    this.name,
    this.mesurments,
    this.id,
  });

  factory MeasuremenAltreationtDatumProduct.fromRawJson(String str) =>
      MeasuremenAltreationtDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasuremenAltreationtDatumProduct.fromJson(Map<String, dynamic> json) => MeasuremenAltreationtDatumProduct(
        productId: json["productId"],
        measurmentVoiceRecording: json["MeasurmentVoiceRecording"] == null
            ? []
            : List<String>.from(json["MeasurmentVoiceRecording"]!.map((x) => x)),
        measurmentSizePreference: json["MeasurmentSizePreference"],
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<ProductMesurment>.from(json["mesurments"]!.map((x) => ProductMesurment.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "MeasurmentVoiceRecording":
            measurmentVoiceRecording == null ? [] : List<dynamic>.from(measurmentVoiceRecording!.map((x) => x)),
        "MeasurmentSizePreference": measurmentSizePreference,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

class ProductMesurment {
  final String? mesurmentName;
  final String? mesurmentNumber;
  final String? mesurmentImage;
  final String? customerOwnMeasurmentImage;
  final String? size;
  final String? alt1;
  final String? alt2;
  final String? id;

  ProductMesurment({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.customerOwnMeasurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.id,
  });

  factory ProductMesurment.fromRawJson(String str) => ProductMesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductMesurment.fromJson(Map<String, dynamic> json) => ProductMesurment(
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

class ProducAltreationtDatum {
  final List<ProducAltreationtDatumProduct>? product;

  ProducAltreationtDatum({
    this.product,
  });

  factory ProducAltreationtDatum.fromRawJson(String str) => ProducAltreationtDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProducAltreationtDatum.fromJson(Map<String, dynamic> json) => ProducAltreationtDatum(
        product: json["product"] == null
            ? []
            : List<ProducAltreationtDatumProduct>.from(
                json["product"]!.map((x) => ProducAltreationtDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
      };
}

class ProducAltreationtDatumProduct {
  final String? name;
  final List<PurpleCategory>? categories;
  final String? id;

  ProducAltreationtDatumProduct({
    this.name,
    this.categories,
    this.id,
  });

  factory ProducAltreationtDatumProduct.fromRawJson(String str) =>
      ProducAltreationtDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProducAltreationtDatumProduct.fromJson(Map<String, dynamic> json) => ProducAltreationtDatumProduct(
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<PurpleCategory>.from(json["categories"]!.map((x) => PurpleCategory.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "_id": id,
      };
}

class PurpleCategory {
  final String? name;
  final List<Alteration>? alteration;
  final String? id;

  PurpleCategory({
    this.name,
    this.alteration,
    this.id,
  });

  factory PurpleCategory.fromRawJson(String str) => PurpleCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurpleCategory.fromJson(Map<String, dynamic> json) => PurpleCategory(
        name: json["name"],
        alteration: json["alteration"] == null
            ? []
            : List<Alteration>.from(json["alteration"]!.map((x) => Alteration.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "alteration": alteration == null ? [] : List<dynamic>.from(alteration!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Alteration {
  final List<String>? alterationFrontImage;
  final List<dynamic>? alterationBackImage;
  final String? id;

  Alteration({
    this.alterationFrontImage,
    this.alterationBackImage,
    this.id,
  });

  factory Alteration.fromRawJson(String str) => Alteration.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Alteration.fromJson(Map<String, dynamic> json) => Alteration(
        alterationFrontImage:
            json["alterationFrontImage"] == null ? [] : List<String>.from(json["alterationFrontImage"]!.map((x) => x)),
        alterationBackImage:
            json["alterationBackImage"] == null ? [] : List<dynamic>.from(json["alterationBackImage"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "alterationFrontImage":
            alterationFrontImage == null ? [] : List<dynamic>.from(alterationFrontImage!.map((x) => x)),
        "alterationBackImage":
            alterationBackImage == null ? [] : List<dynamic>.from(alterationBackImage!.map((x) => x)),
        "_id": id,
      };
}

class ProductDatum {
  final List<ProductDatumProduct>? product;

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
  final String? name;
  final String? productNumber;
  final List<FluffyCategory>? categories;
  final String? fabricImage;
  final String? customerOwnFabricImage;
  final String? fabricName;
  final String? fabricMaterial;
  final String? fabricQuantity;
  final String? quantityType;
  final dynamic fabDashNumber;
  final bool? isHelper;
  final bool? isEmbroidery;
  final bool? isLovojFabric;
  final String? id;
  final List<dynamic>? productImageUrl;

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
    this.isHelper,
    this.isEmbroidery,
    this.isLovojFabric,
    this.id,
    this.productImageUrl,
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
        fabricQuantity: json["fabricQuantity"] == null ? null : json["fabricQuantity"].toString(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        isHelper: json["isHelper"],
        isEmbroidery: json["isEmbroidery"],
        isLovojFabric: json["isLovojFabric"],
        id: json["_id"],
        productImageUrl:
            json["product_image_url"] == null ? [] : List<dynamic>.from(json["product_image_url"]!.map((x) => x)),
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
        "isHelper": isHelper,
        "isEmbroidery": isEmbroidery,
        "isLovojFabric": isLovojFabric,
        "_id": id,
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x)),
      };
}

class FluffyCategory {
  final String? name;
  final List<Style>? styles;
  final String? id;

  FluffyCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory FluffyCategory.fromRawJson(String str) => FluffyCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FluffyCategory.fromJson(Map<String, dynamic> json) => FluffyCategory(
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
  final String? styleName;
  final String? styleType;
  final String? styleImage;
  final String? id;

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
  final String? storeId;
  final String? productId;
  final String? productAlterationId;
  final String? orderNumber;
  final bool? status;
  final String? markedStatus;
  final bool? activeStatus;
  final List<Aligned>? aligned;
  final List<Aligned>? reAligned;
  final List<NotAssignedProductId>? notAssignedProductIds;
  final List<WorkerStatus>? cutterStatus;
  final List<WorkerStatus>? mastertailorStatus;
  final List<WorkerStatus>? stitchingStatus;
  final List<WorkerStatus>? qcStatus;
  final List<WorkerStatus>? deliveryStatus;
  final List<dynamic>? disputed;

  QuickOrderStatus({
    this.storeId,
    this.productId,
    this.productAlterationId,
    this.orderNumber,
    this.status,
    this.markedStatus,
    this.activeStatus,
    this.aligned,
    this.reAligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.stitchingStatus,
    this.qcStatus,
    this.deliveryStatus,
    this.disputed,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) {
    return QuickOrderStatus(
      storeId: json["storeID"],
      productId: json["productID"],
      productAlterationId: json["ProductAlterationID"],
      orderNumber: json["orderNumber"],
      status: json["status"],
      markedStatus: json["markedStatus"],
      activeStatus: json["activeStatus"],
      aligned: json["aligned"] == null
          ? []
          : List<Aligned>.from(json["aligned"]!.map((x) => x is Map<String, dynamic> ? Aligned.fromJson(x) : x)),
      reAligned: json["reAligned"] == null
          ? []
          : List<Aligned>.from(json["reAligned"]!.map((x) => x is Map<String, dynamic> ? Aligned.fromJson(x) : x)),
      notAssignedProductIds: json["notAssignedProductIds"] == null
          ? []
          : List<NotAssignedProductId>.from(
              json["notAssignedProductIds"]!.map((x) => NotAssignedProductId.fromJson(x))),
      cutterStatus: json["cutterStatus"] == null
          ? []
          : List<WorkerStatus>.from(
              json["cutterStatus"]!.map((x) => x is Map<String, dynamic> ? WorkerStatus.fromJson(x) : x)),
      mastertailorStatus: json["mastertailorStatus"] == null
          ? []
          : List<WorkerStatus>.from(
              json["mastertailorStatus"]!.map((x) => x is Map<String, dynamic> ? WorkerStatus.fromJson(x) : x)),
      stitchingStatus: json["stitchingStatus"] == null
          ? []
          : List<WorkerStatus>.from(
              json["stitchingStatus"]!.map((x) => x is Map<String, dynamic> ? WorkerStatus.fromJson(x) : x)),
      qcStatus: json["QCStatus"] == null
          ? []
          : List<WorkerStatus>.from(
              json["QCStatus"]!.map((x) => x is Map<String, dynamic> ? WorkerStatus.fromJson(x) : x)),
      deliveryStatus: json["deliveryStatus"] == null
          ? []
          : List<WorkerStatus>.from(
              json["deliveryStatus"]!.map((x) => x is Map<String, dynamic> ? WorkerStatus.fromJson(x) : x)),
      disputed: json["disputed"] == null ? [] : List<dynamic>.from(json["disputed"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "productID": productId,
        "ProductAlterationID": productAlterationId,
        "orderNumber": orderNumber,
        "status": status,
        "markedStatus": markedStatus,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x)),
        "reAligned": reAligned == null ? [] : List<dynamic>.from(reAligned!.map((x) => x)),
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x.toJson())),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x)),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x)),
        "disputed": disputed == null ? [] : List<dynamic>.from(disputed!.map((x) => x)),
      };
}

class Aligned {
  final String? productId;
  final String? alignedTo;
  final String? workerName;
  final bool? alignedStatus;
  final bool? isHelper;
  final bool? isEmbroidery;
  final String? id;

  Aligned({
    this.productId,
    this.alignedTo,
    this.workerName,
    this.alignedStatus,
    this.isHelper,
    this.isEmbroidery,
    this.id,
  });

  factory Aligned.fromRawJson(String str) => Aligned.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Aligned.fromJson(Map<String, dynamic> json) => Aligned(
        productId: json["productId"],
        alignedTo: json["alignedTo"],
        workerName: json["workerName"],
        alignedStatus: json["alignedStatus"],
        isHelper: json["isHelper"],
        isEmbroidery: json["isEmbroidery"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "alignedTo": alignedTo,
        "workerName": workerName,
        "alignedStatus": alignedStatus,
        "isHelper": isHelper,
        "isEmbroidery": isEmbroidery,
        "_id": id,
      };
}

class WorkerStatus {
  final String? status;
  final String? workerId;
  final String? workerName;
  final String? productId;
  final bool? problem;
  final String? timmer;
  final String? id;
  final String? timmer1;

  WorkerStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
    this.timmer1,
  });

  factory WorkerStatus.fromRawJson(String str) => WorkerStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WorkerStatus.fromJson(Map<String, dynamic> json) => WorkerStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"],
        id: json["_id"],
        timmer1: json["timmer1"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer,
        "_id": id,
        "timmer1": timmer1,
      };
}

class NotAssignedProductId {
  final String? productId;
  final bool? isHelper;
  final bool? isEmbroidery;
  final bool? isLovojFabric;
  final String? id;

  NotAssignedProductId({
    this.productId,
    this.isHelper,
    this.isEmbroidery,
    this.isLovojFabric,
    this.id,
  });

  factory NotAssignedProductId.fromRawJson(String str) => NotAssignedProductId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotAssignedProductId.fromJson(Map<String, dynamic> json) => NotAssignedProductId(
        productId: json["productId"],
        isHelper: json["isHelper"],
        isEmbroidery: json["isEmbroidery"],
        isLovojFabric: json["isLovojFabric"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "isHelper": isHelper,
        "isEmbroidery": isEmbroidery,
        "isLovojFabric": isLovojFabric,
        "_id": id,
      };
}

class SpecialInstructionTionDatum {
  final List<SpecialInstructionDatumProduct>? products;

  SpecialInstructionTionDatum({
    this.products,
  });

  factory SpecialInstructionTionDatum.fromRawJson(String str) => SpecialInstructionTionDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstructionTionDatum.fromJson(Map<String, dynamic> json) => SpecialInstructionTionDatum(
        products: json["products"] == null
            ? []
            : List<SpecialInstructionDatumProduct>.from(
                json["products"]!.map((x) => SpecialInstructionDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class SpecialInstructionDatumProduct {
  final String? productId;
  final String? name;
  final List<ProductSpecialInstruction>? specialInstructions;
  final String? id;

  SpecialInstructionDatumProduct({
    this.productId,
    this.name,
    this.specialInstructions,
    this.id,
  });

  factory SpecialInstructionDatumProduct.fromRawJson(String str) =>
      SpecialInstructionDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstructionDatumProduct.fromJson(Map<String, dynamic> json) => SpecialInstructionDatumProduct(
        productId: json["productId"],
        name: json["name"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<ProductSpecialInstruction>.from(
                json["specialInstructions"]!.map((x) => ProductSpecialInstruction.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
        "_id": id,
      };
}

class ProductSpecialInstruction {
  final List<String>? instructionPhoto;
  final List<String>? instructionNotes;
  final List<dynamic>? instructionVoice;
  final List<dynamic>? instructionHandNotes;
  final String? id;

  ProductSpecialInstruction({
    this.instructionPhoto,
    this.instructionNotes,
    this.instructionVoice,
    this.instructionHandNotes,
    this.id,
  });

  factory ProductSpecialInstruction.fromRawJson(String str) => ProductSpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSpecialInstruction.fromJson(Map<String, dynamic> json) => ProductSpecialInstruction(
        instructionPhoto:
            json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes:
            json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice:
            json["instructionVoice"] == null ? [] : List<dynamic>.from(json["instructionVoice"]!.map((x) => x)),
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
