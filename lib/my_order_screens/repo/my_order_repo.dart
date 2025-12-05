import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/cutter/model/cutter_fabric_Search_model.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_delivery.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_product_status_response.dart';
import 'package:lovoj/my_order_screens/model/my_order_all_orders_response.dart';
import 'package:lovoj/my_order_screens/model/my_order_details_res.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';
import 'package:lovoj/my_order_screens/model/my_order_order_details.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class MyOrderRepo {
  final DioClient dio;
  MyOrderRepo({required this.dio});

  Future<ApiResult<MyOrdersResponseModel>?>? allOrders({bool isActive = true, int page = 1}) async {
    try {
      var response = await dio.get(ApiUrls.myOrderOrderList, queryParameters: {
        "active": isActive,
        "page": page,
      });

      MyOrdersResponseModel result = MyOrdersResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<MyOrderOrderDetails>?>? orderDetails({bool isOffline = false, String orderNumber = ''}) async {
    try {
      var response = await dio.post(
        "${ApiUrls.myOrderOrderDataDetails}?orderNumber=$orderNumber",
        bodyData: json.encode({"type": isOffline ? "Offline" : "Online"}),
      );
      MyOrderOrderDetails result = MyOrderOrderDetails.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<String>?>? changeOrderStatus(String customerId, {String type = "offline", String? productID}) async {
    try {
      var response = await dio.post(
        ApiUrls.myOrderStatusChange,
        bodyData: json.encode({"customerId": customerId, "type": type, "productId": productID}),
      );

      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<MyOrderAdminDeliveryResponse>>? adminDeliveryUpdate(MyOrderAdminDeliveryEvent event) async {
    try {
      var response = await dio.put(
        ApiUrls.myOrderDelveryStatusChange,
        data: json.encode({
          "storeID": event.storeId,
          "customerID": event.customerId,
          "productID": event.productId,
          "productIds": event.productIds,
          "deliveryStatus": "Completed",
          "invoiceID": event.invoiceId,
          "pendingAmount": event.pendingAmount,
        }),
      );

      MyOrderAdminDeliveryResponse res = MyOrderAdminDeliveryResponse.fromJson(response.data);

      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<MyOrderAdminProductStatusResponse>>? adminProductStatusChange(
      MyOrderProductStatusChangeEvent event) async {
    try {
      if ((event.role == "cutter" || !event.isCuttingDone) &&
          event.fabricDashNumber?.isNotEmpty == true &&
          event.fabricQuantity != null) {
        final fabricResponse = await dio.get(
          '${ApiUrls.findFabricSearch}${event.fabricDashNumber}',
        );

        if (fabricResponse.data == null) {
          return ApiResult.failure(NetworkExceptions.notFound("Fabric data not available"));
        }

        final fabricRolls = CutterSearchFabric.fromJson(fabricResponse.data!);

        if (fabricRolls.fabrics?.isEmpty ?? true) {
          return ApiResult.failure(NetworkExceptions.notFound("Fabric Not Found"));
        }

        final suitableRoll = fabricRolls.fabrics?[0].rollInfo?.firstWhereOrNull(
          (e) => (e.rollLength ?? 0) >= (event.fabricQuantity ?? 0),
        );

        if (suitableRoll == null) {
          return ApiResult.failure(NetworkExceptions.notFound("No suitable fabric roll found"));
        }

        final updateFabricResponse = await dio.put(
          ApiUrls.cuttrUpdateFabric,
          data: {
            "fabDashNumber": event.fabricDashNumber,
            "rollIdentity": suitableRoll.rollIdentity,
            "rollLength": event.fabricQuantity,
          },
        );


        // latest code
        if (updateFabricResponse.statusCode == null ||
            updateFabricResponse.statusCode! < 200 ||
            updateFabricResponse.statusCode! >= 400) {
          return ApiResult.failure(NetworkExceptions.badRequest());
        }
      }

      // Step 3: Update order status (common for both cases)
      final response = await dio.put(
        ApiUrls.myOrderUpdateStatus,
        data: {
          "role": event.role,
          "editedRole": "admin",
          "status": "Completed",
          "id": event.id,
          "productId": event.productId,
        },
      );

      if (response.data == null) {
        return ApiResult.failure(NetworkExceptions.notFound("Status update failed"));
      }

      final res = MyOrderAdminProductStatusResponse.fromJson(response.data!);
      ReusableSnackbar(message: "Order Status Updated Successfully", isDefault: false).showSnackMessage();
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception: ${e.message}", error: e, stackTrace: e.stackTrace);

      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found')
            : 'Not Found';
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      } else {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found')
            : 'Not Found';
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      }
    } catch (e, stackTrace) {
      log("Unexpected Error: $e", error: e, stackTrace: stackTrace);
      return ApiResult.failure(NetworkExceptions.unexpectedError());
    }
  }

  Future<ApiResult<MyOrderListModel>> getOrders(
      {String type = 'b2b', int page = 1, int limit = 10, bool isActive = true}) async {
    try {
      var response = await dio.get(ApiUrls.myorderGetOrderListing, queryParameters: {
        "active": isActive,
        "page": page,
        "limit": limit,
        "type":type,
      });
      MyOrderListModel result = MyOrderListModel.fromJson(response.data);
      debugPrint("ORders Api Response ${response.data}");
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<MyOrderAllProductsResponse>> orders({int page = 1, int limit = 10, bool isActive = true, String? tabType}) async {
    try {
      final Map<String, dynamic> queryParams = {
        "active": isActive,
        "page": page,
        "limit": limit,
      };
      if (tabType != null && tabType.isNotEmpty) {
        final t = tabType.toLowerCase();
        final mappedType = t == 'store' ? 'b2b' : (t == 'lovoj' ? 'b2c' : t);
        queryParams["type"] = mappedType;
      }

      // Client-side filtering only; do not send filter params to backend

      final response = await dio.get(ApiUrls.myorderOrders, queryParameters: queryParams);
      final result = MyOrderAllProductsResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<MyOrderDetailsModel>> getOrderDetails(String orderId, String type) async {
    try {
      var response = await dio.get(ApiUrls.myorderOrdersInfo, queryParameters: {
        "orderId": orderId,
        "type": type,
      });
      final data = response.data;
      if ((type.toLowerCase() == 'b2c') && data is Map<String, dynamic> &&
          (data['b2c_orders'] is List) && (data['b2c_orders'] as List).isNotEmpty) {
        final Map<String, dynamic> o = (data['b2c_orders'] as List).first as Map<String, dynamic>;
        final Map<String, dynamic> cust = (o['customer_data'] as Map?)?.cast<String, dynamic>() ?? {};
        final Map<String, dynamic> addr = (o['address_data'] as Map?)?.cast<String, dynamic>() ?? {};
        
        // Map B2C products to readymadeProductData format
        final List<dynamic> products = (o['products'] as List?) ?? [];
        final List<Map<String, dynamic>> readymadeProducts = products.map((p) {
          final productData = (p as Map<String, dynamic>)?['product_data'] as Map<String, dynamic>?;
          return {
            "_id": productData?['_id']?.toString(),
            "productNumber": productData?['_id']?.toString() ?? productData?['product_number']?.toString(),
            "productName": productData?['category_data']?['name']?.toString() ?? 
                           productData?['category']?.toString() ?? 
                           productData?['type']?.toString(),
            "ReadymadeProductImage": productData?['fabric_data']?['fab_image']?.toString() ??
                                    productData?['product_image_url']?[0]?['image_url']?.toString(),
            "gender": productData?['gender']?.toString(),
            "productPrice": productData?['price']?.toString(),
          };
        }).toList();

        final mapped = B2BOrder.fromJson({
          "customerData": [
            {
              "customerName": cust['name']?.toString(),
              "email": cust['email']?.toString(),
              "phoneNumber": cust['mobileNumber']?.toString(),
            }
          ],
          "billingData": [
            {
              "CustomersSection": [
                {
                  "customerName": cust['name']?.toString(),
                  "email": cust['email']?.toString(),
                  "phoneNumber": cust['mobileNumber']?.toString(),
                  "ShippingAddress": addr['address_1']?.toString(),
                }
              ],
              "CoastSection": [
                {
                  "TotalAmount": (o['total_amount']?.toString()),
                  "DeliveryDate": o['expected_delivery']?.toString(),
                }
              ]
            }
          ],
          "quickOrderStatus": {
            "orderNumber": o['order_number']?.toString(),
            "status": true,
            "markedStatus": o['order_status']?.toString(),
          },
          "readymadeProductData": readymadeProducts.isNotEmpty ? [
            {
              "products": readymadeProducts,
            }
          ] : [],
          "readymadeAccessoriesData": [],
          "measurementData": [],
          "productData": [],
          "specialInstructionData": [],
          "producAltreationtData": [],
          "measuremenAltreationtData": [],
          "specialInstructionAltreationData": [],
          "disputed": [],
        });
        final mappedModel = MyOrderDetailsModel(
          success: data['success'] == true,
          message: data['message']?.toString(),
          b2BOrder: [mapped],
        );
        return ApiResult.success(mappedModel);
      }

      MyOrderDetailsModel result = MyOrderDetailsModel.fromJson(data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }
}
