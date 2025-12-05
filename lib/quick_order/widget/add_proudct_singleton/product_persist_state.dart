import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';

abstract class QuickOrderAddProductState {
  @protected
  ValueNotifier<List<FormProductItem>> _list = ValueNotifier<List<FormProductItem>>([]);
  ValueNotifier<QuickOrderFormModel> _order = ValueNotifier<QuickOrderFormModel>(QuickOrderFormModel());
  ValueNotifier<List<FormProductItem>> get quickOrderProducts => _list;
  ValueNotifier<QuickOrderFormModel> get order => _order;

  void addCustomer(OrderCustomer customer) {
    _order.value.orderCustomer = customer;
    _order.notifyListeners();
  }

  void addOrderId(String orderId) {
    _order.value.orderNumber = orderId;
    _order.notifyListeners();
  }

  void addProduct(OrderProduct item) {
    if (_order.value.orderProduct != null) {
      _order.value.orderProduct!.add(item);
    } else {
      _order.value.orderProduct = [item];
    }
    _order.notifyListeners();
  }

  void delete(int index) {
    _order.value.orderProduct!.removeAt(index);
    _order.notifyListeners();
  }

  void copy(int index) {
    _order.value.orderProduct!.add(
      OrderProduct(
        buttons: json.decode(
          json.encode(_order.value.orderProduct![index].buttons),
        ),
        embroidery: json.decode(
          json.encode(_order.value.orderProduct![index].embroidery),
        ),
        fabricImage: json.decode(
          json.encode(_order.value.orderProduct![index].fabricImage),
        ),
        fabricMaterial: json.decode(
          json.encode(_order.value.orderProduct![index].fabricMaterial),
        ),
        fabricName: json.decode(
          json.encode(_order.value.orderProduct![index].fabricName),
        ),
        fabricQuantiy: json.decode(
          json.encode(_order.value.orderProduct![index].fabricQuantiy),
        ),
        orderProductContrast: json.decode(
          json.encode(_order.value.orderProduct![index].orderProductContrast),
        ),
        orderProductMeasuremnet: json.decode(
          json.encode(_order.value.orderProduct![index].orderProductMeasuremnet),
        ),
        orderProductStyles: json.decode(
          json.encode(_order.value.orderProduct![index].orderProductStyles),
        ),
        ordereProductSpeacialInstruction: json.decode(
          json.encode(_order.value.orderProduct![index].ordereProductSpeacialInstruction),
        ),
        productImage: json.decode(
          json.encode(_order.value.orderProduct![index].productImage),
        ),
        productName: json.decode(
          json.encode(_order.value.orderProduct![index].productName),
        ),
        productNumber: json.decode(
          json.encode(_order.value.orderProduct![index].productNumber),
        ),
        quanityType: json.decode(
          json.encode(_order.value.orderProduct![index].quanityType),
        ),
      ),
    );
    _order.notifyListeners();
  }

  void addStyle(int index, OrderProductStyle styles) {
    _order.value.orderProduct![index].orderProductStyles!.add(styles);
    _order.notifyListeners();
  }

  void addMesaurment(int index, OrderProductMeasuremnet measurments) {
    _order.value.orderProduct![index].orderProductMeasuremnet = measurments;
    _order.notifyListeners();
  }

  void addInstruction(int index, List<OrdereProductSpeacialInstruction> instruction) {
    _order.value.orderProduct![index].ordereProductSpeacialInstruction = instruction;
    _order.notifyListeners();
  }

  void addContrast(int index, OrderProductContrast contrast) {
    _order.value.orderProduct![index].orderProductContrast = contrast;
    _order.notifyListeners();
  }

  void addFabricDetails(int index,
      {String? fabricName = null,
      String? fabricImage = null,
      String? fabricMaterial = null,
      String? fabricQuantiy = null,
      String? quantityType = null,
      ReusableImageType imageType = ReusableImageType.File}) {
    if (fabricImage != null) {
      _order.value.orderProduct![index].fabricImage = fabricImage;
    }
    if (fabricName != null) {
      _order.value.orderProduct![index].fabricName = fabricName;
    }
    if (fabricMaterial != null) {
      _order.value.orderProduct![index].fabricMaterial = fabricMaterial;
    }
    if (fabricQuantiy != null) {
      _order.value.orderProduct![index].fabricQuantiy = fabricQuantiy;
    }
    if (quantityType != null) {
      _order.value.orderProduct![index].quanityType = quantityType;
    }
    _order.notifyListeners();
  }

  void replaceStyle(int pIndex, int sIndex, OrderProductStyle newStyle) {
    _order.value.orderProduct![pIndex].orderProductStyles![sIndex] = newStyle;
    _list.notifyListeners();
  }

  void clearALl() {
    _order.value = QuickOrderFormModel();
    try {
      _order.notifyListeners();
    } catch (e) {
      debugPrint("Error Changing order Notifier $e");
    }
  }
}

class FormProductItem {
  String productName;
  String id;
  String subId;
  String? fabricImage;
  ReusableImageType fabricImageType;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuanity;
  String? quantityType;
  List<ProductStyleItem> pruductStyles;

  FormProductItem(
      {required this.productName,
      required this.id,
      required this.subId,
      this.fabricImage = null,
      this.fabricImageType = ReusableImageType.File,
      this.fabricName = null,
      this.fabricMaterial = null,
      this.fabricQuanity = null,
      this.quantityType = null,
      required this.pruductStyles});
}

class ProductStyleItem {
  String title;
  String styleName;
  String styleImage;
  String subId;
  String? styleNumber;

  ProductStyleItem(
      {required this.title, required this.styleName, required this.styleImage, required this.subId, this.styleNumber});
}
