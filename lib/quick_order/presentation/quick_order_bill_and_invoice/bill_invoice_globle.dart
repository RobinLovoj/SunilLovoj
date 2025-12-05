import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/mock_data.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_and_invoice_request.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_invoice_form_model.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';
import 'package:recase/recase.dart';

part 'alteration_order.dart';
part 'bill_invoice_page.dart';
part 'customer_details.dart';
part 'customised_order.dart';
part 'readyMade_order.dart';
part 'total_cost.dart';

class PriceBreakupField {
  String name;
  double? price;

  PriceBreakupField({
    required this.name,
    this.price,
  });
}

class BillInvoiceForm {
  TextEditingController customernameController;
  TextEditingController mobileController;
  TextEditingController emailController;
  bool priceBreakup;
  String gstTreatment;
  bool tax;
  TextEditingController gstInController;
  TextEditingController invoiceNoController;
  TextEditingController invoiceDateController;
  TextEditingController shippingAddressController;
  TextEditingController billingAddressController;
  bool urgentOrder;
  TextEditingController? customisedPriceController;
  bool pickFromStore;
  bool deliveryAddress;
  TextEditingController deliveryCostController;
  TextEditingController aternateDateController;
  TextEditingController deliveryDateController;
  bool customerNameNotEdit;
  bool phoneNumberNotEdit;
  bool emailNotEdit;
  bool gstINNotEdit;
  bool invoiceNumberNotEdit;
  bool shippingAddressNotEdit;
  bool billingAddressNotEdit;
  bool gst;
  String selectedValue;
  bool isAccepted;
  bool sameAsShipping;
  List<BillProduct> product;
  List<BillAlterationProduct> alterProduct;
  bool isRadio;
  bool isCoupon;
  bool deliveryCostNotEdit;
  bool couponNotEdit;
  bool paymentAdvanceNotEdit;
  String totoalAmount;
  String paymentMethod;
  TextEditingController paymentCostController;
  TextEditingController transactionIdController;
  TextEditingController couponController;
  BillReadyMadeProducts readymade;
  TextEditingController flatHouseNoController;
  TextEditingController areaStreetVillageController;
  TextEditingController landmarkController;
  TextEditingController townCityController;
  TextEditingController pincodeController;
  List<bool> customOptions;

  BillInvoiceForm({
    required this.customernameController,
    required this.mobileController,
    required this.emailController,
    this.priceBreakup = false,
    this.gstTreatment = '',
    this.tax = false,
    this.totoalAmount = '0',
    this.paymentMethod = 'Cash',
    required this.gstInController,
    required this.invoiceNoController,
    required this.invoiceDateController,
    required this.shippingAddressController,
    required this.billingAddressController,
    required this.transactionIdController,
    this.urgentOrder = false,
    required this.customisedPriceController,
    this.pickFromStore = false,
    this.deliveryAddress = false,
    required this.deliveryCostController,
    required this.aternateDateController,
    required this.deliveryDateController,
    required this.customerNameNotEdit,
    required this.phoneNumberNotEdit,
    required this.emailNotEdit,
    required this.gstINNotEdit,
    required this.invoiceNumberNotEdit,
    required this.shippingAddressNotEdit,
    required this.billingAddressNotEdit,
    required this.gst,
    required this.selectedValue,
    required this.isAccepted,
    required this.sameAsShipping,
    required this.product,
    required this.alterProduct,
    required this.isRadio,
    required this.isCoupon,
    required this.deliveryCostNotEdit,
    required this.couponNotEdit,
    required this.paymentAdvanceNotEdit,
    required this.paymentCostController,
    required this.couponController,
    required this.readymade,
    required this.flatHouseNoController,
    required this.areaStreetVillageController,
    required this.landmarkController,
    required this.townCityController,
    required this.pincodeController,
    required this.customOptions,
  });

  Map<String, dynamic> toJson() {
    return {
      'customerName': customernameController.text,
      'phoneNumber': mobileController.text,
      'email': emailController.text,
      'priceBreakup': priceBreakup,
      'gstTreatment': gstTreatment,
      'tax': tax,
      'gstIn': gstInController.text,
      'invoiceNumber': invoiceNoController.text,
      'invoiceDate': invoiceDateController.text,
      'shippingAddress': shippingAddressController.text,
      'billingAddress': billingAddressController.text,
      'urgentOrder': urgentOrder,
      'pickFromStore': pickFromStore,
      'deliveryAddress': deliveryAddress,
      'deliveryCost': deliveryCostController.text,
      'alternateDate': aternateDateController.text,
      'deliveryDate': deliveryDateController.text,
      'customerNameNotEdit': customerNameNotEdit,
      'phoneNumberNotEdit': phoneNumberNotEdit,
      'emailNotEdit': emailNotEdit,
      'gstINNotEdit': gstINNotEdit,
      'invoiceNumberNotEdit': invoiceNumberNotEdit,
      'shippingAddressNotEdit': shippingAddressNotEdit,
      'billingAddressNotEdit': billingAddressNotEdit,
      'gst': gst,
      'selectedValue': selectedValue,
      'isAccepted': isAccepted,
      'sameAsShipping': sameAsShipping,
      'product': product.map((e) => e.toJson()).toList(),
      'alterProduct': alterProduct.map((e) => e.toJson()).toList(),
      'isRadio': isRadio,
      'isCoupon': isCoupon,
      'deliveryCostNotEdit': deliveryCostNotEdit,
      'couponNotEdit': couponNotEdit,
      'paymentAdvanceNotEdit': paymentAdvanceNotEdit,
      'totoalAmount': totoalAmount,
      'paymentMethod': paymentMethod,
      'paymentCost': paymentCostController.text,
      'transactionId': transactionIdController.text,
      'coupon': couponController.text,
      'readymade': readymade.toJson(),
      'flatHouseNo': flatHouseNoController.text,
      'areaStreetVillage': areaStreetVillageController.text,
      'landmark': landmarkController.text,
      'townCity': townCityController.text,
      'pincode': pincodeController.text,
      'customOptions': customOptions,
    };
  }

  factory BillInvoiceForm.fromJson(Map<String, dynamic> json) {
    return BillInvoiceForm(
      customernameController: TextEditingController(text: json['customerName'] ?? ''),
      mobileController: TextEditingController(text: json['phoneNumber'] ?? ''),
      emailController: TextEditingController(text: json['email'] ?? ''),
      priceBreakup: json['priceBreakup'] ?? false,
      gstTreatment: json['gstTreatment'] ?? '',
      tax: json['tax'] ?? false,
      gstInController: TextEditingController(text: json['gstIn'] ?? ''),
      invoiceNoController: TextEditingController(text: json['invoiceNumber'] ?? ''),
      invoiceDateController: TextEditingController(text: json['invoiceDate'] ?? ''),
      shippingAddressController: TextEditingController(text: json['shippingAddress'] ?? ''),
      billingAddressController: TextEditingController(text: json['billingAddress'] ?? ''),
      urgentOrder: json['urgentOrder'] ?? false,
      customisedPriceController: TextEditingController(text: json['customisedPrice']?.toString() ?? ''),
      pickFromStore: json['pickFromStore'] ?? false,
      deliveryAddress: json['deliveryAddress'] ?? false,
      deliveryCostController: TextEditingController(text: json['deliveryCost']?.toString() ?? ''),
      aternateDateController: TextEditingController(text: json['alternateDate'] ?? ''),
      deliveryDateController: TextEditingController(text: json['deliveryDate'] ?? ''),
      customerNameNotEdit: json['customerNameNotEdit'] ?? false,
      phoneNumberNotEdit: json['phoneNumberNotEdit'] ?? false,
      emailNotEdit: json['emailNotEdit'] ?? false,
      gstINNotEdit: json['gstINNotEdit'] ?? false,
      invoiceNumberNotEdit: json['invoiceNumberNotEdit'] ?? false,
      shippingAddressNotEdit: json['shippingAddressNotEdit'] ?? false,
      billingAddressNotEdit: json['billingAddressNotEdit'] ?? false,
      gst: json['gst'] ?? false,
      selectedValue: json['selectedValue'] ?? '',
      isAccepted: json['isAccepted'] ?? false,
      sameAsShipping: json['sameAsShipping'] ?? false,
      product: (json['product'] as List<dynamic>?)?.map((e) => BillProduct.fromJson(e)).toList() ?? [],
      alterProduct:
          (json['alterProduct'] as List<dynamic>?)?.map((e) => BillAlterationProduct.fromJson(e)).toList() ?? [],
      isRadio: json['isRadio'] ?? false,
      isCoupon: json['isCoupon'] ?? false,
      deliveryCostNotEdit: json['deliveryCostNotEdit'] ?? false,
      couponNotEdit: json['couponNotEdit'] ?? false,
      paymentAdvanceNotEdit: json['paymentAdvanceNotEdit'] ?? false,
      totoalAmount: json['totoalAmount']?.toString() ?? '0',
      paymentMethod: json['paymentMethod'] ?? 'Cash',
      paymentCostController: TextEditingController(text: json['paymentCost']?.toString() ?? ''),
      transactionIdController: TextEditingController(text: json['transactionId'] ?? ''),
      couponController: TextEditingController(text: json['coupon'] ?? ''),
      readymade:
          json['readymade'] != null ? BillReadyMadeProducts.fromJson(json['readymade']) : BillReadyMadeProducts.empty(),
      flatHouseNoController: TextEditingController(text: json['flatHouseNo'] ?? ''),
      areaStreetVillageController: TextEditingController(text: json['areaStreetVillage'] ?? ''),
      landmarkController: TextEditingController(text: json['landmark'] ?? ''),
      townCityController: TextEditingController(text: json['townCity'] ?? ''),
      pincodeController: TextEditingController(text: json['pincode'] ?? ''),
      customOptions: List<bool>.from(json['customOptions'] ?? []),
    );
  }

  BillInvoiceForm deepCopy() {
    return BillInvoiceForm.fromJson(this.toJson());
  }

  void onPriceBreakupChanged(bool value, int productIndex) {
    priceBreakup = value;
    if (value && (product[productIndex].priceBreakupFields?.isEmpty ?? true)) {
      product[productIndex].priceBreakupFields = [
        PriceBreakupField(
          name: 'Fabric Price',
        ),
      ];
    }
  }
}

class BillProduct {
  String? id;
  String? productName;
  String? description;
  String? productImage;
  String? productNumber;
  String? fabricName;
  String? fabricImage;
  String? fabricMaterial;
  String? fabricQuantiy;
  String? fabricNumber;
  String? fabDashNUmber;
  String? quanityType;
  FabImage? fabric;
  String? gender;
  String? category;
  double? price;
  double? basePrice;
  String? gst;
  StoreId? storeData;
  String? customerOwnFabricImage;
  List<StylistFabricRoll>? stylistRollCombo;
  int? selectedRoll;
  String? hsnOrSac;
  int? quantity;
  String? unit;
  double? rate;
  double? discount;
  double? taxableValue;
  double? cgst;
  double? sgst;
  bool? isLovojFabric;
  double? igst;
  double? total;
  List<PriceBreakupField>? priceBreakupFields;
  bool priceBreakup;
  bool embroidery;
  bool dyer;
  double? previousBasePrice;

  BillProduct({
    this.id,
    this.productName,
    required this.description,
    this.productImage,
    this.productNumber,
    this.fabricName,
    this.fabricImage,
    this.fabricMaterial,
    this.fabricQuantiy,
    this.fabricNumber,
    this.fabDashNUmber,
    this.price,
    this.basePrice,
    this.fabric,
    this.quanityType = 'Mtr',
    this.gst = '',
    this.customerOwnFabricImage,
    this.gender,
    this.category,
    this.storeData,
    this.stylistRollCombo = const [],
    this.selectedRoll = -1,
    this.hsnOrSac,
    this.quantity,
    this.unit,
    this.rate,
    this.discount,
    this.taxableValue,
    this.cgst,
    this.sgst,
    this.igst,
    this.total,
    this.priceBreakupFields,
    this.priceBreakup = false,
    this.embroidery = false,
    this.dyer = false,
    this.previousBasePrice,
    this.isLovojFabric,
  });

  factory BillProduct.fromRawJson(String str) => BillProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillProduct.fromJson(Map<String, dynamic> json) {
    debugPrint("${json['embroidery']}");
          return BillProduct(
      id: json["id"],
      fabric: json['fabric'],
      storeData: json['store_data'],
      productName: json["productName"],
      productImage: json["productImage"],
      productNumber: json["productNumber"],
      fabDashNUmber: json['fabricDashNumber'],
      fabricName: json["fabricName"] ?? json["customerfabricName"],
      fabricImage: json["fabricImage"] ?? json["customerOwnFabricImage"],
      fabricMaterial: json["fabricMaterial"] ?? json["customerfabricMaterial"],
      fabricQuantiy: json["fabricQuantiy"] ?? json["customerfabricQuantiy"],
      fabricNumber: json["fabricNumber"],
      quanityType: json["quanityType"],
      gender: json['gender'],
      category: json['category'],
      gst: json["gst"],
      price: (json["price"] ?? 0).toDouble(),
      basePrice: (json["basePrice"] ?? 0).toDouble(),
      customerOwnFabricImage: json['customerOwnFabricImage'],
      stylistRollCombo: json['stylistRollCombo'] == null
          ? null
          : List.from(json['stylistRollCombo'].map((x) => StylistFabricRoll.fromJson(x))),
      selectedRoll: json['selectedRoll'],
      hsnOrSac: json["hsnOrSac"],
      quantity: json["quantity"],
      unit: json["unit"],
      rate: (json["rate"] ?? 0).toDouble(),
      discount: (json["discount"] ?? 0).toDouble(),
      taxableValue: (json["taxableValue"] ?? 0).toDouble(),
      cgst: (json["cgst"] ?? 0).toDouble(),
      sgst: (json["sgst"] ?? 0).toDouble(),
      igst: (json["igst"] ?? 0).toDouble(),
      total: (json["total"] ?? 0).toDouble(),
      description: json["description"] ?? '',
      priceBreakupFields: json['priceBreakupFields'] != null
          ? List<PriceBreakupField>.from(
              json['priceBreakupFields'].map((e) => PriceBreakupField(
                    name: e['name'],
                    price: e['price']?.toDouble(),
                  )),
            )
          : [],
      priceBreakup: json['priceBreakup'] ?? false,
      embroidery: json['embroidery'] ?? false,
      dyer: json['dyer'] ?? false,
      previousBasePrice: json['previousBasePrice']?.toDouble(),
      isLovojFabric: json['isLovojFabric'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "fabric": fabric,
        "store_data": storeData,
        "productName": productName,
        "productImage": productImage,
        "productNumber": productNumber,
        "fabricName": fabricName,
        "fabricImage": fabricImage,
        "fabricDashNumber": fabDashNUmber,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricMaterial": fabricMaterial,
        "fabricQuantiy": fabricQuantiy,
        "fabricNumber": fabricNumber,
        "quanityType": quanityType,
        "gender": gender,
        "price": price,
        "basePrice": basePrice,
        "gst": gst,
        "category": category,
        "stylistRollCombo": stylistRollCombo,
        "selectedRoll": selectedRoll,
        "hsnOrSac": hsnOrSac,
        "quantity": quantity,
        "unit": unit,
        "rate": rate,
        "discount": discount,
        "taxableValue": taxableValue,
        "cgst": cgst,
        "sgst": sgst,
        "igst": igst,
        "total": total,
        "priceBreakupFields": priceBreakupFields
            ?.map((e) => {
                  'name': e.name,
                  'price': e.price,
                })
            .toList(),
        'priceBreakup': priceBreakup,
        'embroidery': embroidery,
        'dyer': dyer,
        'previousBasePrice': previousBasePrice,
        'isLovojFabric': isLovojFabric,
      };

  Map<String, dynamic> toInvoiceItemJson() => {
        "product_id": id,
        "name": productName,
        "description": "$category / $fabricMaterial",
        "hsnOrSac": hsnOrSac ?? "",
        "quantity": quantity,
        "unit": unit,
        "rate": rate,
        "discount": discount,
        "taxableValue": taxableValue,
        "cgst": cgst,
        "sgst": sgst,
        "igst": igst ?? 0,
        "total": total,
      };
}

class BillReadyMadeProducts {
  List<OrderAccessoriesProduct> accessories;
  List<OrderReadymadeProduct> readyMade;

  BillReadyMadeProducts({
    required this.accessories,
    required this.readyMade,
  });

  factory BillReadyMadeProducts.fromJson(Map<String, dynamic> json) {
    return BillReadyMadeProducts(
      accessories: (json['accessories'] as List<dynamic>)
          .map((e) => OrderAccessoriesProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      readyMade: (json['readyMade'] as List<dynamic>)
          .map((e) => OrderReadymadeProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessories': accessories.map((e) => e.toJson()).toList(),
      'readyMade': readyMade.map((e) => e.toJson()).toList(),
    };
  }

  static BillReadyMadeProducts empty() {
    return BillReadyMadeProducts(
      accessories: [],
      readyMade: [],
    );
  }
}

class AlterationCategory {
  final String? name;
  final List<String>? alterFrontImages;
  final List<String>? alterbackImages;
  final String? id;

  AlterationCategory({
    this.name,
    this.alterFrontImages,
    this.alterbackImages,
    this.id,
  });
}

class BillAlterationProduct {
  String? id;
  String? productName;
  double? price;
  double? basePrice;
  double? previousBasePrice;
  String? notes;
  String? description;
  String? imageUrl;
  List<AlterationCategory>? categories;
  List<PriceBreakupField>? priceBreakupFields;
  bool priceBreakup;
  // Invoice-related fields
  String? hsn;
  int quantity;
  String unit;
  double rate;
  double discount;
  double taxableValue;
  double cgst;
  double sgst;
  double igst;
  double total;
  bool embroidery;
  bool dyer;

  BillAlterationProduct({
    this.id,
    this.productName,
    this.price,
    this.basePrice,
    this.previousBasePrice,
    this.notes,
    this.description,
    this.imageUrl,
    this.categories,
    this.priceBreakupFields,
    this.priceBreakup = false,
    this.hsn,
    this.quantity = 1,
    this.unit = "pcs",
    double? rate,
    double? discount,
    double? taxableValue,
    double? cgst,
    double? sgst,
    double? igst,
    double? total,
    this.embroidery = false,
    this.dyer = false,
  })  : rate = rate ?? price ?? 0,
        discount = discount ?? 0,
        taxableValue = taxableValue ?? price ?? 0,
        cgst = cgst ?? 0,
        sgst = sgst ?? 0,
        igst = igst ?? 0,
        total = total ?? price ?? 0;

  factory BillAlterationProduct.fromJson(Map<String, dynamic> json) {
    return BillAlterationProduct(
      id: json['id'],
      productName: json['productName'],
      price: (json['price'] != null) ? json['price'].toDouble() : null,
      basePrice: (json['basePrice'] != null) ? json['basePrice'].toDouble() : null,
      previousBasePrice: (json['previousBasePrice'] != null) ? json['previousBasePrice'].toDouble() : null,
      notes: json['notes'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      hsn: json['hsn'],
      quantity: json['quantity'] ?? 1,
      unit: json['unit'] ?? "pcs",
      rate: (json['rate'] ?? json['price'])?.toDouble() ?? 0,
      discount: (json['discount'] ?? 0).toDouble(),
      taxableValue: (json['taxableValue'] ?? json['price'])?.toDouble() ?? 0,
      cgst: (json['cgst'] ?? 0).toDouble(),
      sgst: (json['sgst'] ?? 0).toDouble(),
      igst: (json['igst'] ?? 0).toDouble(),
      total: (json['total'] ?? json['price'])?.toDouble() ?? 0,
      categories: json['categories'] != null
          ? List<AlterationCategory>.from(
              json['categories'].map((e) => AlterationCategory(
                    name: e['name'],
                    alterFrontImages: List<String>.from(e['alterFrontImages'] ?? []),
                    alterbackImages: List<String>.from(e['alterbackImages'] ?? []),
                    id: e['id'],
                  )),
            )
          : null,
      priceBreakupFields: json['priceBreakupFields'] != null
          ? List<PriceBreakupField>.from(
              json['priceBreakupFields'].map((e) => PriceBreakupField(
                    name: e['name'],
                    price: (e['price'] != null) ? e['price'].toDouble() : null,
                  )),
            )
          : null,
      priceBreakup: json['priceBreakup'] ?? false,
      embroidery: json['embroidery'] ?? false,
      dyer: json['dyer'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'productName': productName,
        'price': price,
        'basePrice': basePrice,
        'previousBasePrice': previousBasePrice,
        'notes': notes,
        'description': description,
        'imageUrl': imageUrl,
        'categories': categories
            ?.map((e) => {
                  'name': e.name,
                  'alterFrontImages': e.alterFrontImages,
                  'alterbackImages': e.alterbackImages,
                  'id': e.id,
                })
            .toList(),
        'hsn': hsn,
        'quantity': quantity,
        'unit': unit,
        'rate': rate,
        'discount': discount,
        'taxableValue': taxableValue,
        'cgst': cgst,
        'sgst': sgst,
        'igst': igst,
        'total': total,
        'priceBreakupFields': priceBreakupFields
            ?.map((e) => {
                  'name': e.name,
                  'price': e.price,
                })
            .toList(),
        'priceBreakup': priceBreakup,
        'embroidery': embroidery,
        'dyer': dyer,
      };

  Map<String, dynamic> toInvoiceItemJson() => {
        "product_id": id,
        "name": productName,
        "description": description ?? notes ?? '',
        "hsnOrSac": hsn ?? "",
        "quantity": quantity,
        "unit": unit,
        "rate": rate,
        "discount": discount,
        "taxableValue": taxableValue,
        "cgst": cgst,
        "sgst": sgst,
        "igst": igst,
        "total": total,
      };
}

ValueNotifier<BillInvoiceForm> form = ValueNotifier<BillInvoiceForm>(BillInvoiceForm(
  priceBreakup: false,
  aternateDateController:
      TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 05)))),
  billingAddressController: TextEditingController(),
  customernameController: TextEditingController(),
  customisedPriceController: TextEditingController(),
  transactionIdController: TextEditingController(),
  deliveryCostController: TextEditingController(text: '150'),
  deliveryDateController:
      TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 07)))),
  emailController: TextEditingController(),
  gstInController: TextEditingController(),
  invoiceDateController: TextEditingController(),
  invoiceNoController: TextEditingController(),
  mobileController: TextEditingController(),
  shippingAddressController: TextEditingController(),
  deliveryAddress: false,
  pickFromStore: false,
  gstTreatment: 'Unregistered Business,Business that has not registered under GST',
  tax: false,
  urgentOrder: false,
  customerNameNotEdit: true,
  emailNotEdit: true,
  gst: false,
  gstINNotEdit: true,
  invoiceNumberNotEdit: true,
  phoneNumberNotEdit: true,
  shippingAddressNotEdit: true,
  billingAddressNotEdit: true,
  isAccepted: false,
  sameAsShipping: false,
  selectedValue: '[DL] - Delhi',
  product: [],
  alterProduct: [],
  readymade: BillReadyMadeProducts(accessories: [], readyMade: []),
  couponController: TextEditingController(text: 'FIRST ORDER'),
  couponNotEdit: true,
  deliveryCostNotEdit: true,
  isRadio: true,
  isCoupon: true,
  paymentAdvanceNotEdit: true,
  paymentCostController: TextEditingController(text: ''),
  flatHouseNoController: TextEditingController(text: 'Enter Flat, House no, Building'),
  areaStreetVillageController: TextEditingController(text: 'Enter Area, Street, Sector, Village'),
  landmarkController: TextEditingController(text: 'Enter landmarkController'),
  townCityController: TextEditingController(text: 'Enter Town/City'),
  pincodeController: TextEditingController(text: 'Enter pincodeController'),
  customOptions: [],
));

void clearBillForm() {
  form.value = BillInvoiceForm(
    priceBreakup: false,
    aternateDateController:
        TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 05)))),
    billingAddressController: TextEditingController(),
    customernameController: TextEditingController(),
    customisedPriceController: TextEditingController(),
    transactionIdController: TextEditingController(),
    deliveryCostController: TextEditingController(text: '150'),
    deliveryDateController:
        TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 07)))),
    emailController: TextEditingController(),
    gstInController: TextEditingController(),
    invoiceDateController: TextEditingController(),
    invoiceNoController: TextEditingController(),
    mobileController: TextEditingController(),
    shippingAddressController: TextEditingController(),
    deliveryAddress: false,
    pickFromStore: false,
    gstTreatment: 'Unregistered Business,Business that has not registered under GST',
    tax: false,
    urgentOrder: false,
    customerNameNotEdit: true,
    emailNotEdit: true,
    gst: false,
    gstINNotEdit: true,
    invoiceNumberNotEdit: true,
    phoneNumberNotEdit: true,
    shippingAddressNotEdit: true,
    billingAddressNotEdit: true,
    isAccepted: false,
    sameAsShipping: false,
    selectedValue: '[DL] - Delhi',
    product: [],
    alterProduct: [],
    readymade: BillReadyMadeProducts(accessories: [], readyMade: []),
    couponController: TextEditingController(text: 'FIRST ORDER'),
    couponNotEdit: true,
    deliveryCostNotEdit: true,
    isRadio: true,
    isCoupon: true,
    paymentAdvanceNotEdit: true,
    paymentCostController: TextEditingController(text: ''),
    flatHouseNoController: TextEditingController(text: 'Enter Flat, House no, Building'),
    areaStreetVillageController: TextEditingController(text: 'Enter Area, Street, Sector, Village'),
    landmarkController: TextEditingController(text: 'Enter landmarkController'),
    townCityController: TextEditingController(text: 'Enter Town/City'),
    pincodeController: TextEditingController(text: 'Enter pincodeController'),
    customOptions: [],
  );
  try {
    form.notifyListeners();
  } catch (e) {
    debugPrint("Error Clearing Bill form $e");
  }
}

class LTRTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final bool? readOnly;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final bool? isLabelExcluded;
  final String? excludedLabelText;
  final TextStyle? excludedLabelStyle;
  final double? boderRadius;
  final Color? focusedBorderColor;
  final Color? enableBorderColor;
  final Color? hintColor;
  final double? borderWidth;
  final InputBorder? border;

  const LTRTextField({
    Key? key,
    required this.controller,
    this.hintText,
    this.readOnly,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType,
    this.isLabelExcluded,
    this.excludedLabelText,
    this.excludedLabelStyle,
    this.boderRadius,
    this.focusedBorderColor,
    this.enableBorderColor,
    this.hintColor,
    this.borderWidth,
    this.border,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.identity(),
      child: ReusableTextField(
        controller: controller,
        hintText: hintText,
        readOnly: readOnly,
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        validator: validator,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        inputType: keyboardType,
        isLabelExcluded: isLabelExcluded,
        excludedLabelText: excludedLabelText,
        excludedLabelStyle: excludedLabelStyle,
        boderRadius: boderRadius,
        focusedBorderColor: focusedBorderColor,
        enableBorderColor: enableBorderColor,
        hintColor: hintColor,
        borderWidth: borderWidth,
        border: border,
        textStyle: TextStyle(
          fontSize: 14.sp,
          color: Colors.black,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
          height: 1.2,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }
}
