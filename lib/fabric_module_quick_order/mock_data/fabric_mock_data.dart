// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_bill_invoice/fabric_bill_invoice_components/fabric_customer_details.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_bill_invoice/fabric_bill_invoice_components/fabric_order.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_bill_invoice/fabric_bill_invoice_components/fabric_total_cost.dart';

import '../../app/app_svg_images/svg_images.dart';

List<FabricQuickOrderList> fabricQuickOrder = [
  FabricQuickOrderList(
      image: SvgPicture.asset(
        SvgImages.customer,
      ),
      title: 'Customer'),
  FabricQuickOrderList(
      image: SvgPicture.asset(
        SvgImages.products,
      ),
      title: 'Products'),
  FabricQuickOrderList(
      image: SvgPicture.asset(
        SvgImages.specialInstructions,
      ),
      title: 'Special Instructions'),
  FabricQuickOrderList(
      image: SvgPicture.asset(
        SvgImages.billInvoice,
      ),
      title: 'Bill & Invoice'),
];

class FabricQuickOrderList {
  String? title;
  Widget image;
  void Function()? onTa;
  FabricQuickOrderList({
    this.title,
    required this.image,
  });
}

class FabricCustomerProduct {
  final String? productName;
  final String? fabricName;
  final String? fabricMaterial;
  final String? fabricQuantity;
  final String? imageUrl;
  FabricCustomerProduct({
    this.productName,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.imageUrl,
  });
}

List<FabricCustomerProduct> fabricCustomerProductList = [
  FabricCustomerProduct(
    productName: 'Shirt',
    fabricName: 'Cotton',
    fabricMaterial: 'Cotton',
    fabricQuantity: '12',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/6b73/00c2/064645f11cbb51d1e2122479d70c0243?Expires=1701648000&Signature=UJCYUuZhCz0dcaCMEKg6n2Ev2ut-etKqNuoPXq1KPDv9~Fk58-0P0~79sf8FpO9CL72ZCZQlugD9e6W8b0OOqKfR5M5YhbX5ywVY-9i3qh6XeHNyLNs2Q1pX66sUhLv~XwdxZnkAiqZ4WJqYXBzHcrNf-rSIQtN681OqzYCZYWzclXzEqL0EpRKTLAC9WduWxro5QBZ8RvzsUqGZFSPlz205XGmZEX7qaPaiXlrPHSmjZEUSeWvt2KfRrTro2Ps8~04LzcyoFHEcRp~Y4WsgCOYZQcDhvv3m3NV0uqsrT2-0~HK-tJu8jkQ3Eyq~cgBIibFlt9m4OjcB-kMUtGKI4Q__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  ),
  FabricCustomerProduct(
    productName: 'Pant',
    fabricName: 'Rayon',
    fabricMaterial: 'Silk',
    fabricQuantity: '25',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e126/b9dd/1951fdf553a8918b416961f88f645c1d?Expires=1701648000&Signature=HfM9xG5Qakxk2dch~iEVc1dW20bPCSvQMS-fXketPW~G-JRamKPY7O3RRZfWf2ICWFYTxaD~dF2xTCwELzXAiCn9I131Unm-I3sEgH0nlEg1kUCI75QFS-Od2C6g~Xk6Rp7fgDNC6qR8NepjjSw~3pxDyGJA1Vz556R0QiO9x7RnJn0q9AODuCQYEU5mDnqk4rvrWjfi~BAM4wHQyr6S-BGQ-cTxSdEMehiiuxLcbP7LFjPm4M03V3K9iCoNqS3bFdqHD~iEXLSSRgqmJ6TiICjmjYa4qe2ulBtKcSAU8qudO5Z2-F1hWATiBuJdAy1AT9-2h-pEMdD~X3gqtYIwrA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  ),
];

class FabricBillInvoiceForm {
  String? mobileNumber;
  TextEditingController? mobileController;
  String? email;
  TextEditingController? emailController;
  String? customerName;
  TextEditingController? customernameController;

  String? invoiceDate;
  TextEditingController? invoiceDateController;
  String? gstIn;
  TextEditingController? gstInController;
  String? aternateDate;
  TextEditingController? aternateDateController;
  String? deliveryDate;
  TextEditingController? deliveryDateController;
  FabricBillInvoiceForm({
    this.mobileNumber,
    this.mobileController,
    this.email,
    this.emailController,
    this.customerName,
    this.customernameController,
    this.invoiceDate,
    this.invoiceDateController,
    this.gstIn,
    this.gstInController,
    this.aternateDateController,
    this.deliveryDateController,
  });

  String toJson() {
    return '{mobile: $mobileNumber, email: $email, customerName: $customerName,  invoiceDate: $invoiceDate, gstIn: $gstIn, AlternatDate : $aternateDate, deliveryDate: $deliveryDate}';
  }
}

class FabricBillInvoiceExpandedList {
  String title;
  Widget child;
  FabricBillInvoiceExpandedList({required this.title, required this.child});
}

List<FabricBillInvoiceExpandedList> fabricExpandedList = [
  FabricBillInvoiceExpandedList(
    title: 'Customer Details',
    child: FabricCustomerDetails(),
  ),
  FabricBillInvoiceExpandedList(
    title: 'Fabric Order',
    child: FabricOrder(),
  ),
  FabricBillInvoiceExpandedList(
    title: 'Total Cost',
    child: FabricTotalCost(),
  ),
];

class FabricOrderList {
  final String? image;
  final String? productName;
  final String? fabricName;
  final String? fabricMaterial;
  final String? fabricQuantity;
  String? price;
  String? gst;
  FabricOrderList({
    this.image,
    this.productName,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.price,
    this.gst,
  });
}

List<FabricOrderList> fabricOrderList = [
  FabricOrderList(
    image:
        'https://s3-alpha-sig.figma.com/img/6b73/00c2/064645f11cbb51d1e2122479d70c0243?Expires=1701648000&Signature=UJCYUuZhCz0dcaCMEKg6n2Ev2ut-etKqNuoPXq1KPDv9~Fk58-0P0~79sf8FpO9CL72ZCZQlugD9e6W8b0OOqKfR5M5YhbX5ywVY-9i3qh6XeHNyLNs2Q1pX66sUhLv~XwdxZnkAiqZ4WJqYXBzHcrNf-rSIQtN681OqzYCZYWzclXzEqL0EpRKTLAC9WduWxro5QBZ8RvzsUqGZFSPlz205XGmZEX7qaPaiXlrPHSmjZEUSeWvt2KfRrTro2Ps8~04LzcyoFHEcRp~Y4WsgCOYZQcDhvv3m3NV0uqsrT2-0~HK-tJu8jkQ3Eyq~cgBIibFlt9m4OjcB-kMUtGKI4Q__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    productName: 'Shirt',
    fabricName: 'Fabric Name',
    fabricMaterial: 'Fabric Material',
    fabricQuantity: '5',
    price: '',
    gst: '',
  ),
  FabricOrderList(
    image:
        'https://s3-alpha-sig.figma.com/img/e126/b9dd/1951fdf553a8918b416961f88f645c1d?Expires=1701648000&Signature=HfM9xG5Qakxk2dch~iEVc1dW20bPCSvQMS-fXketPW~G-JRamKPY7O3RRZfWf2ICWFYTxaD~dF2xTCwELzXAiCn9I131Unm-I3sEgH0nlEg1kUCI75QFS-Od2C6g~Xk6Rp7fgDNC6qR8NepjjSw~3pxDyGJA1Vz556R0QiO9x7RnJn0q9AODuCQYEU5mDnqk4rvrWjfi~BAM4wHQyr6S-BGQ-cTxSdEMehiiuxLcbP7LFjPm4M03V3K9iCoNqS3bFdqHD~iEXLSSRgqmJ6TiICjmjYa4qe2ulBtKcSAU8qudO5Z2-F1hWATiBuJdAy1AT9-2h-pEMdD~X3gqtYIwrA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    productName: 'Pant',
    fabricName: 'Fabric Name',
    fabricMaterial: 'Fabric Material',
    fabricQuantity: '2',
    price: '',
    gst: '',
  ),
];

// class FabricReadyMadeList {
//   final String? image;
//   final String? productName;
//   final String? size;
//   String? price;
//   String? gst;
//   FabricReadyMadeList({
//     this.image,
//     this.productName,
//     this.size,
//     this.price,
//     this.gst,
//   });
// }

// List<FabricReadyMadeList> fabricReadyMadeList = [
//   FabricReadyMadeList(
//     image:
//         'https://s3-alpha-sig.figma.com/img/3733/931f/fe192f5883d0aea66f260832fcb777a9?Expires=1701043200&Signature=RImq5uJBhPTEju1HdQ5CkO5kFdrrAvcKZvFOzIFdIgPZqehmzywtBqw4srhGEFgZmKhg~x7daGZrPu7Vyi0IO4ORTVeD62SI1Pr2foPAiINWBkL~wpHLiAADre7Ky6fKRL4dns3NGcS3X3RRuLplRkD6UW3AAQomFyA13iiiGInZbYwMy4EgmpzkJsCYvQgZQ36zJwAuXY2SkdjpqN~7XsriTzwyZfq7yPcooxZCedClAfDcXhSlTj30L4KKDEwp7M-9oPE2r9TFUX37Cr4XMZx9~drhg-UKU1lOHnZEEO8WO9MMxF1XLM4Za5UDDdiT09puZUeSPO23XQx~qW2rlw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
//     productName: 'Shirt',
//     size: 'L',
//     price: '',
//     gst: '',
//   ),
//   FabricReadyMadeList(
//     image:
//         'https://s3-alpha-sig.figma.com/img/bfe5/9e6d/5bf291494b2fe66a56669ab50460471c?Expires=1701043200&Signature=CIONyXXC-hWzFtSqbrV0bZYKJSzQTa7ZK9b4LEcL-soCeSjVggHaMoPnDBpGg97qpRwL~SF4r5h1TEtLiRx2BjNSO0si-II~WHK26GtT18EnTcnLUh9P7EYT2xD9gE0~tY0ozb0cMlDUf0s9x4liAL26OV5keVqUFvp14gnVCU5PTVPz4~ucpvMnaOrS4BGkePfiCyROwazZVAlVAoMAi0eXH36xZvnoLLPWa95Bn0FcKvWuda6NazUjLvlWr6olu8dZ3RWWBIHME0ZCKBHdXP5QGjBkbNs~e8xNXHsjwJfGvBb7JQn1p6VPOAXU2C8zC~v0Vt-jIzgIAIhjyi8LuA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
//     productName: 'Tie',
//     size: 'M',
//     price: '',
//     gst: '',
//   ),
// ];

class FabricStateList {
  final String? code;
  final String? stateName;
  FabricStateList({this.code, this.stateName});
}

List<FabricStateList> fabricStateList = [
  FabricStateList(code: '[AN]', stateName: 'Andaman and Nicobar Islands'),
  FabricStateList(code: '[AD]', stateName: 'Andhra Pradesh'),
  FabricStateList(code: '[AD]', stateName: 'Arunachal Pradesh'),
  FabricStateList(code: '[AS]', stateName: 'Assam'),
  FabricStateList(code: '[BR]', stateName: 'Bihar'),
  FabricStateList(code: '[CH]', stateName: 'Chandigarh'),
  FabricStateList(code: '[CG]', stateName: 'Chhattisgarh'),
  FabricStateList(
      code: '[DN]', stateName: 'Dadra and Nagar Haveli and Daman and Diu'),
  FabricStateList(code: '[DD]', stateName: 'Daman and Diu'),
  FabricStateList(code: '[DL]', stateName: 'Delhi'),
  FabricStateList(code: '[FC]', stateName: 'Foreign Country'),
  FabricStateList(code: '[GA]', stateName: 'Goa'),
  FabricStateList(code: '[GJ]', stateName: 'Gujarat'),
  FabricStateList(code: '[HR]', stateName: 'Haryana'),
  FabricStateList(code: '[HP]', stateName: 'Himachal Pradesh'),
  FabricStateList(code: '[JK]', stateName: 'Jammu and Kashmir'),
  FabricStateList(code: '[JH]', stateName: 'Jharkhand'),
  FabricStateList(code: '[KA]', stateName: 'Karnataka'),
  FabricStateList(code: '[KL]', stateName: 'Kerala'),
  FabricStateList(code: '[LA]', stateName: 'Ladakh'),
  FabricStateList(code: '[LD]', stateName: 'Lakshadweep'),
  FabricStateList(code: '[MP]', stateName: 'Madhya Pradesh'),
  FabricStateList(code: '[MH]', stateName: 'Maharashtra'),
  FabricStateList(code: '[MH]', stateName: 'Manipur'),
  FabricStateList(code: '[MZ]', stateName: 'Mizoram'),
  FabricStateList(code: '[NL]', stateName: 'Nagaland'),
  FabricStateList(code: '[OD]', stateName: 'Odisha'),
  FabricStateList(code: '[OT]', stateName: 'Other Territory'),
  FabricStateList(code: '[PY]', stateName: 'Puducherry'),
  FabricStateList(code: '[PB]', stateName: 'Panjab'),
  FabricStateList(code: '[TS]', stateName: 'Telangana'),
  FabricStateList(code: '[TR]', stateName: 'Tripura'),
  FabricStateList(code: '[UP]', stateName: 'Uttar Pradesh'),
  FabricStateList(code: '[UK]', stateName: 'Uttarakhand'),
  FabricStateList(code: '[WB]', stateName: 'West Bengal'),
];
