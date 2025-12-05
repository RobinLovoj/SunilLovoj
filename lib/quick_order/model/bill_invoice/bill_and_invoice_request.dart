

class BillandInvoiceRequest {
  String? customerId;
  List<CustomerSection>? customersSection;
  List<CoastSection>? coastSection;
  List<ProductSection>? productSection;
  // Optional selections
  List<String>? helperProducts; // for dyer selections
  List<String>? embroideryProducts; // for embroidery selections

  BillandInvoiceRequest({
    this.customerId,
    this.customersSection,
    this.coastSection,
    this.productSection,
    this.helperProducts,
    this.embroideryProducts,
  });

  factory BillandInvoiceRequest.fromJson(Map<String, dynamic> json) => BillandInvoiceRequest(
    customerId: json["customerId"],
    customersSection: json["CustomersSection"] == null 
        ? [] 
        : List<CustomerSection>.from(json["CustomersSection"]!.map((x) => CustomerSection.fromJson(x))),
    coastSection: json["CoastSection"] == null 
        ? [] 
        : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
    productSection: json["ProductSection"] == null 
        ? [] 
        : List<ProductSection>.from(json["ProductSection"]!.map((x) => ProductSection.fromJson(x))),
    helperProducts: json['helperProducts'] == null ? null : List<String>.from(json['helperProducts'].map((x) => x.toString())),
    embroideryProducts: json['embroideryProducts'] == null ? null : List<String>.from(json['embroideryProducts'].map((x) => x.toString())),
  );

  Map<String, dynamic> toJson() => {
    "customerId": customerId,
    "CustomersSection": customersSection?.map((x) => x.toJson()).toList(),
    "CoastSection": coastSection?.map((x) => x.toJson()).toList(),
    "ProductSection": productSection?.map((x) => x.toJson()).toList(),
    if ((helperProducts?.isNotEmpty ?? false)) "helperProducts": helperProducts,
    if ((embroideryProducts?.isNotEmpty ?? false)) "embroideryProducts": embroideryProducts,
  };
}

class CustomerSection {
  String? customerName;
  String? gender;
  String? email;
  String? phoneNumber;
  String? dateOfBirth;
  String? country;
  bool? gstTreatment;
  String? business;
  String? gstIn;
  String? invoiceNumber;
  String? invoiceDate;
  String? shippingAddress;
  String? billingAddress;
  String? placeOfSupply;
  bool? urgentOrder;

  CustomerSection({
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
  });

  factory CustomerSection.fromJson(Map<String, dynamic> json) => CustomerSection(
    customerName: json["customerName"],
    gender: json["gender"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    dateOfBirth: json["dateOfBirth"],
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
    "InvoiceDate": invoiceDate,
    "ShippingAddress": shippingAddress,
    "BillingAddress": billingAddress,
    "placeOfSupply": placeOfSupply,
    "UrgentOrder": urgentOrder,
  };
}

class CoastSection {
  bool? pickupFromStore;
  bool? deliveryAddress;
  double? deliveryCoast;
  String? coupon;
  double? subTotal;
  double? deliveryCharges;
  double? couponAmount;
  double? cgst;
  double? sgst;
  double? totalAmount;
  double? paymentAdvance;
  double? pendingAmount;
  String? deliveryDate;
  String? alternationDate;
  bool? invoice;
  bool? measurements;
  bool? stylesAndFabrics;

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
  });

  factory CoastSection.fromJson(Map<String, dynamic> json) => CoastSection(
    pickupFromStore: json["PickupFromStore"],
    deliveryAddress: json["DeliveryAddress"],
    deliveryCoast: json["DeliveryCoast"]?.toDouble(),
    coupon: json["Coupon"],
    subTotal: json["SubTotal"]?.toDouble(),
    deliveryCharges: json["DeliveryCharges"]?.toDouble(),
    couponAmount: json["CouponAmount"]?.toDouble(),
    cgst: json["Cgst"]?.toDouble(),
    sgst: json["Sgst"]?.toDouble(),
    totalAmount: json["TotalAmount"]?.toDouble(),
    paymentAdvance: json["PaymentAdvance"]?.toDouble(),
    pendingAmount: json["PendingAmount"]?.toDouble(),
    deliveryDate: json["DeliveryDate"],
    alternationDate: json["AlternationDate"],
    invoice: json["Invoice"],
    measurements: json["Measurements"],
    stylesAndFabrics: json["StylesAndFabrics"],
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
  };
}

class ProductSection {
  String? productId;
  int? quantity;
  double? cgst;
  double? sgst;
  double? igst;
  double? price;
  PriceBreakup? priceBreakup;

  ProductSection({
    this.productId,
    this.quantity,
    this.cgst,
    this.sgst,
    this.igst,
    this.price,
    this.priceBreakup,
  });

  factory ProductSection.fromJson(Map<String, dynamic> json) => ProductSection(
    productId: json["product_id"],
    quantity: json["quantity"],
    cgst: json["cgst"]?.toDouble(),
    sgst: json["sgst"]?.toDouble(),
    igst: json["igst"]?.toDouble(),
    price: json["price"]?.toDouble(),
    priceBreakup: json["price_breakup"] == null ? null : PriceBreakup.fromJson(json["price_breakup"]),
  );

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "quantity": quantity,
    "cgst": cgst,
    "sgst": sgst,
    "igst": igst,
    "price": price,
    "price_breakup": priceBreakup?.toJson(),
  };
}

class PriceBreakup {
  double? fabricPrice;
  double? makingCharges;
  double? trimsPrice;
  List<AdditionalPrice>? additionalPrice;

  PriceBreakup({
    this.fabricPrice,
    this.makingCharges,
    this.trimsPrice,
    this.additionalPrice,
  });

  factory PriceBreakup.fromJson(Map<String, dynamic> json) => PriceBreakup(
    fabricPrice: json["fabric_price"]?.toDouble(),
    makingCharges: json["making_charges"]?.toDouble(),
    trimsPrice: json["trims_price"]?.toDouble(),
    additionalPrice: json["additional_price"] == null 
        ? [] 
        : List<AdditionalPrice>.from(json["additional_price"]!.map((x) => AdditionalPrice.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "fabric_price": fabricPrice,
    "making_charges": makingCharges,
    "trims_price": trimsPrice,
    "additional_price": additionalPrice?.map((x) => x.toJson()).toList(),
  };
}

class AdditionalPrice {
  String? name;
  double? price;

  AdditionalPrice({
    this.name,
    this.price,
  });

  factory AdditionalPrice.fromJson(Map<String, dynamic> json) => AdditionalPrice(
    name: json.keys.first,
    price: json[json.keys.first]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    name ?? "": price,
  };
}
