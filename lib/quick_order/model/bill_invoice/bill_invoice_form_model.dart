
import 'package:flutter/material.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';

class BillInvoiceExpandedList {
  String title;
  Widget child;
  BillInvoiceExpandedList({required this.title, required this.child});
}

List<BillInvoiceExpandedList> expandedList = [
  BillInvoiceExpandedList(
    title: 'Customer Details',
    child: CustomerDetails(),
  ),
  BillInvoiceExpandedList(
    title: 'Customised Order',
    child: CustomisedOrder(),
  ),
  BillInvoiceExpandedList(
    title: 'Alteration Order',
    child: AlterationdOrder(),
  ),
  BillInvoiceExpandedList(
    title: 'Readymade Order',
    child: ReadyMadeOrder(),
  ),
  BillInvoiceExpandedList(
    title: 'Total Cost',
    child: TotalCost(),
  ),
];

class ReadyMadeList {
  final String? image;
  final String? productName;
  final String? size;
  String? price;
  String? gst;
  ReadyMadeList({
    this.image,
    this.productName,
    this.size,
    this.price,
    this.gst,
  });
}

List<ReadyMadeList> readyMadeList = [
  ReadyMadeList(
    image:
        'https://s3-alpha-sig.figma.com/img/3733/931f/fe192f5883d0aea66f260832fcb777a9?Expires=1701043200&Signature=RImq5uJBhPTEju1HdQ5CkO5kFdrrAvcKZvFOzIFdIgPZqehmzywtBqw4srhGEFgZmKhg~x7daGZrPu7Vyi0IO4ORTVeD62SI1Pr2foPAiINWBkL~wpHLiAADre7Ky6fKRL4dns3NGcS3X3RRuLplRkD6UW3AAQomFyA13iiiGInZbYwMy4EgmpzkJsCYvQgZQ36zJwAuXY2SkdjpqN~7XsriTzwyZfq7yPcooxZCedClAfDcXhSlTj30L4KKDEwp7M-9oPE2r9TFUX37Cr4XMZx9~drhg-UKU1lOHnZEEO8WO9MMxF1XLM4Za5UDDdiT09puZUeSPO23XQx~qW2rlw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    productName: 'Shirt',
    size: 'L',
    price: '',
    gst: '',
  ),
  ReadyMadeList(
    image:
        'https://s3-alpha-sig.figma.com/img/bfe5/9e6d/5bf291494b2fe66a56669ab50460471c?Expires=1701043200&Signature=CIONyXXC-hWzFtSqbrV0bZYKJSzQTa7ZK9b4LEcL-soCeSjVggHaMoPnDBpGg97qpRwL~SF4r5h1TEtLiRx2BjNSO0si-II~WHK26GtT18EnTcnLUh9P7EYT2xD9gE0~tY0ozb0cMlDUf0s9x4liAL26OV5keVqUFvp14gnVCU5PTVPz4~ucpvMnaOrS4BGkePfiCyROwazZVAlVAoMAi0eXH36xZvnoLLPWa95Bn0FcKvWuda6NazUjLvlWr6olu8dZ3RWWBIHME0ZCKBHdXP5QGjBkbNs~e8xNXHsjwJfGvBb7JQn1p6VPOAXU2C8zC~v0Vt-jIzgIAIhjyi8LuA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    productName: 'Tie',
    size: 'M',
    price: '',
    gst: '',
  ),
];

class StateList {
  final String? code;
  final String? stateName;
  StateList({this.code, this.stateName});
}

List<StateList> stateList = [
  StateList(code: '[AN]', stateName: 'Andaman and Nicobar Islands'),
  StateList(code: '[AD]', stateName: 'Andhra Pradesh'),
  StateList(code: '[AD]', stateName: 'Arunachal Pradesh'),
  StateList(code: '[AS]', stateName: 'Assam'),
  StateList(code: '[BR]', stateName: 'Bihar'),
  StateList(code: '[CH]', stateName: 'Chandigarh'),
  StateList(code: '[CG]', stateName: 'Chhattisgarh'),
  StateList(code: '[DN]', stateName: 'Dadra and Nagar Haveli and Daman and Diu'),
  StateList(code: '[DD]', stateName: 'Daman and Diu'),
  StateList(code: '[DL]', stateName: 'Delhi'),
  StateList(code: '[FC]', stateName: 'Foreign Country'),
  StateList(code: '[GA]', stateName: 'Goa'),
  StateList(code: '[GJ]', stateName: 'Gujarat'),
  StateList(code: '[HR]', stateName: 'Haryana'),
  StateList(code: '[HP]', stateName: 'Himachal Pradesh'),
  StateList(code: '[JK]', stateName: 'Jammu and Kashmir'),
  StateList(code: '[JH]', stateName: 'Jharkhand'),
  StateList(code: '[KA]', stateName: 'Karnataka'),
  StateList(code: '[KL]', stateName: 'Kerala'),
  StateList(code: '[LA]', stateName: 'Ladakh'),
  StateList(code: '[LD]', stateName: 'Lakshadweep'),
  StateList(code: '[MP]', stateName: 'Madhya Pradesh'),
  StateList(code: '[MH]', stateName: 'Maharashtra'),
  StateList(code: '[MH]', stateName: 'Manipur'),
  StateList(code: '[MZ]', stateName: 'Mizoram'),
  StateList(code: '[NL]', stateName: 'Nagaland'),
  StateList(code: '[OD]', stateName: 'Odisha'),
  StateList(code: '[OT]', stateName: 'Other Territory'),
  StateList(code: '[PY]', stateName: 'Puducherry'),
  StateList(code: '[PB]', stateName: 'Panjab'),
  StateList(code: '[TS]', stateName: 'Telangana'),
  StateList(code: '[TR]', stateName: 'Tripura'),
  StateList(code: '[UP]', stateName: 'Uttar Pradesh'),
  StateList(code: '[UK]', stateName: 'Uttarakhand'),
  StateList(code: '[WB]', stateName: 'West Bengal'),
];
