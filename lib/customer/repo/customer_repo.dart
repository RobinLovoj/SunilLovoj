import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/customer/bloc/customer_event.dart';
import 'package:lovoj/customer/model/add_customer_model.dart';
import 'package:lovoj/customer/model/customer_list_model.dart';
import 'package:lovoj/customer/model/customer_search_model.dart';
import 'package:lovoj/customer/model/order_history_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CustomerRepo {
  final DioClient? dioClient;

  CustomerRepo({required this.dioClient});

  Future<ApiResult<AddCustomerModel?>?>? addCustomer(CustomerAddEvent event) async {
    try {
      var data = FormData.fromMap({
        "country": event.form?.country ?? "",
        "phoneNumber": event.form?.mobileNumber ?? "",
        "email": event.form?.email ?? "",
        "alternatePhoneNumber": event.form?.alternateNumber ?? "",
        "customerName": event.form?.customerName ?? "",
        "gender": event.form?.gender ?? "",
        "dateOfBirth": event.form?.dob ?? "",
        "address": event.form?.address ?? "",
      });

      if (event.customerFront != null && event.customerFront != "No") {
        data.files.add(MapEntry('customerFront',
            await MultipartFile.fromFile(event.customerFront.toString(), contentType: MediaType('image', 'jpeg'))));
      }
      if (event.customerBack != null && event.customerBack != "No") {
        data.files.add(MapEntry('customerBack',
            await MultipartFile.fromFile(event.customerBack.toString(), contentType: MediaType('image', 'jpeg'))));
      }
      if (event.customerSide != null && event.customerSide != "No") {
        data.files.add(MapEntry('customerSide',
            await MultipartFile.fromFile(event.customerSide.toString(), contentType: MediaType('image', 'jpeg'))));
      }
      bool isUpdate = event.isUpdate;

      var response = await dioClient?.request(
        isUpdate ? "${ApiUrls.quickOrderCustomerUpdate}${event.id}" : ApiUrls.qucickOrderCreateCustomer,
        method: isUpdate ? 'PUT' : 'POST',
        bodyData: data,
      );

      final result = AddCustomerModel.fromJson(response?.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<CustomerSearchModel?>?>? search(String query) async {
    try {
      var response = await dioClient?.get("${ApiUrls.quickOrdersearchUser}", queryParameters: {"search": query});
      CustomerSearchModel result = CustomerSearchModel.fromJson(response?.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<CustomerListModel?>?>? list(int page, String storeId) async {
    try {
      var response = await dioClient?.get(
        ApiUrls.settingCostomerList,
        queryParameters: {"page": page, "storeId": storeId},
      );

      if (response?.statusCode == 200) {
        final result = CustomerListModel.fromJson(response?.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response?.data['message']));
      }
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<OrderDetailsModel?>?>? orderDetails(String type, String customerId) async {
    try {
      var response =
          await dioClient?.get(ApiUrls.customerOrderDetails, queryParameters: {"type": type, "customerId": customerId});

      final result = OrderDetailsModel.fromJson(response?.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }
}
