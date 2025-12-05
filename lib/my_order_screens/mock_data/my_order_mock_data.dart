import 'package:easy_localization/easy_localization.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

List<OfflineCustomer> combinedList(List<OfflineCustomer> list1, List<OnlineCustomer> list2) {
  List<OfflineCustomer> finalList = [
    ...list1,
    ...(list2
        .map(
          (e) => OfflineCustomer(
            isOnline: true,
            billingData: e.billingData
                    ?.map(
                      (b) => BillingDatum(
                        coastSection: b.coastSection?.map((c) => CoastSection.fromJson(c.toJson())).toList(),
                        customersSection:
                            b.customersSection?.map((c) => CustomersSection.fromJson(c.toJson())).toList(),
                        createdAt: b.createdAt,
                        customerId: b.customerId,
                        id: b.id,
                        storeId: b.storeId,
                        updatedAt: b.updatedAt,
                        v: b.v,
                      ),
                    )
                    .toList() ??
                [],
            contrastData: e.contrastData
                    ?.map((b) => ContrastDatum(
                        products: b.products
                            ?.map(
                              (p) => ContrastDatumProduct.fromJson(p.toJson()),
                            )
                            .toList()))
                    .toList() ??
                [],
            customerData: e.customerData?.map((b) => CustomerDatum.fromJson(e.toJson())).toList() ?? [],
            measurementData: e.measurementData
                    ?.map(
                      (b) => Datum(
                          products: b.products
                              ?.map((e) => MeasurementDatumProduct(
                                    id: e.id,
                                    measurmentSizePreference: e.measurmentSizePreference,
                                    measurmentVoiceRecording: e.measurmentVoiceRecording,
                                    mesurments: e.mesurments?.map((m) => Mesurment.fromJson(m.toJson())).toList(),
                                    name: e.name,
                                    productId: e.productId,
                                    specialInstructions: e.specialInstructions
                                        ?.map((s) => SpecialInstruction.fromJson(s.toJson()))
                                        .toList(),
                                  ))
                              .toList()),
                    )
                    .toList() ??
                [],
            specialInstructionData: e.specialInstructionData
                    ?.map(
                      (b) => Datum(
                          products: b.products
                              ?.map((e) => MeasurementDatumProduct(
                                    id: e.id,
                                    measurmentSizePreference: e.measurmentSizePreference,
                                    measurmentVoiceRecording: e.measurmentVoiceRecording,
                                    mesurments: e.mesurments?.map((m) => Mesurment.fromJson(m.toJson())).toList(),
                                    name: e.name,
                                    productId: e.productId,
                                    specialInstructions: e.specialInstructions
                                        ?.map((s) => SpecialInstruction.fromJson(s.toJson()))
                                        .toList(),
                                  ))
                              .toList()),
                    )
                    .toList() ??
                [],
            productData: e.productData
                    ?.map((b) => ProductDatum(product: b.product?.map((p) => Product.fromJson(p.toJson())).toList()))
                    .toList() ??
                [],
            readymadeAccessoriesData: e.readymadeAccessoriesData
                    ?.map(
                      (b) => ReadymadeAccessoriesData(
                        accessories: b.accessories?.map((a) => Accessory.fromJson(a.toJson())).toList(),
                      ),
                    )
                    .toList() ??
                [],
            readymadeProductData: e.readymadeProductData
                    ?.map(
                      (b) => ReadymadeProductDatum(
                        products: b.products?.map((a) => ReadymadeProductDatumProduct.fromJson(a.toJson())).toList(),
                      ),
                    )
                    .toList() ??
                [],
            quickOrderStatus: QuickOrderStatus(
              activeStatus: e.quickOrderStatus?.activeStatus,
              aligned: e.quickOrderStatus?.aligned?.map((e) => Aligned.fromJson(e.toJson())).toList(),
              cutterStatus: e.quickOrderStatus?.cutterStatus?.map((e) => CutterStatus.fromJson(e.toJson())).toList(),
              masterStatus: e.quickOrderStatus?.masterStatus?.map((e) => CutterStatus.fromJson(e.toJson())).toList(),
              stichingStatus:
                  e.quickOrderStatus?.stichingStatus?.map((e) => CutterStatus.fromJson(e.toJson())).toList(),
              qcStatus: e.quickOrderStatus?.qcStatus?.map((e) => CutterStatus.fromJson(e.toJson())).toList(),
              deliveryStatus:
                  e.quickOrderStatus?.deliveryStatus?.map((e) => CutterStatus.fromJson(e.toJson())).toList(),
              markedStatus: e.quickOrderStatus?.markedStatus ?? "Completed",
              orderNumber: e.quickOrderStatus?.orderNumber,
              productID: e.quickOrderStatus?.productID,
              status: e.quickOrderStatus?.status,
              storeId: e.quickOrderStatus?.storeId,
            ),
            id: e.id,
          ),
        )
        .toList())
  ];
  //  TO DO LATER
  // if (finalList.length > 0) {
  //   finalList.sort((a, b) {
  //     DateTime? aDate = a.billingData?.firstOrNull?.createdAt;
  //     DateTime? bDate = b.billingData?.firstOrNull?.createdAt;
  //     return bDate?.compareTo(aDate ?? DateTime.now()) ?? -1;
  //   });
  // }
  return finalList;
}

List<OfflineCustomer> filteredList(List<OfflineCustomer> list, String type,
    {bool isDate = false, String dateFrom = '', String dateTo = ''}) {
  List<OfflineCustomer> _filterOrder = [];
  switch (type) {
    case 'in-progress':
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                ((e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'completed') &&
                    e.quickOrderStatus!.status == true) &&
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder = _temp
            .where((e) => e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'completed')
            .toList();
      }

      break;
    case 'incomplete':
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                ((e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'incomplete') &&
                    e.quickOrderStatus!.status == false) &&
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder = _temp
            .where((e) => e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'incomplete')
            .toList();
      }

      break;
    case 'disputed':
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                (e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'disputed') &&
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder = _temp
            .where((e) => e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'disputed')
            .toList();
      }

      break;
    case 'readytodeliver':
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                (e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'readytodeliver' ||
                    (e.productData != null &&
                        e.productData![0].product != null &&
                        e.productData![0].product!.isEmpty &&
                        ((e.readymadeProductData != null &&
                                e.readymadeProductData!.isNotEmpty &&
                                e.readymadeProductData![0].products != null &&
                                e.readymadeProductData![0].products!.isNotEmpty) ||
                            (e.readymadeAccessoriesData != null &&
                                e.readymadeAccessoriesData!.isNotEmpty &&
                                e.readymadeAccessoriesData![0].accessories != null &&
                                e.readymadeAccessoriesData![0].accessories!.isNotEmpty)))) &&
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder = _temp.where((e) {
          return e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'readytodeliver' ||
              (e.productData != null &&
                  e.productData![0].product != null &&
                  e.productData![0].product!.isEmpty &&
                  ((e.readymadeProductData != null &&
                          e.readymadeProductData!.isNotEmpty &&
                          e.readymadeProductData![0].products != null &&
                          e.readymadeProductData![0].products!.isNotEmpty) ||
                      (e.readymadeAccessoriesData != null &&
                          e.readymadeAccessoriesData!.isNotEmpty &&
                          e.readymadeAccessoriesData![0].accessories != null &&
                          e.readymadeAccessoriesData![0].accessories!.isNotEmpty)));
        }).toList();
      }
      break;
    case 'delivered':
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                (e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'delivered') &&
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder = _temp
            .where((e) => e.quickOrderStatus!.markedStatus.toString().replaceAll(" ", "").toLowerCase() == 'delivered')
            .toList();
      }
      break;
    default:
      List<OfflineCustomer> _temp = List.from(list);
      if (isDate) {
        _filterOrder = _temp
            .where((e) =>
                e.billingData != null &&
                e.billingData!.isNotEmpty &&
                e.billingData![0].createdAt!.isAfter(DateFormat("dd-MM-yyyy").parse(dateFrom)) &&
                e.billingData![0].createdAt!.isBefore(DateFormat("dd-MM-yyyy").parse(dateTo)))
            .toList();
      } else {
        _filterOrder.clear();
      }

      break;
  }
  return _filterOrder;
}
