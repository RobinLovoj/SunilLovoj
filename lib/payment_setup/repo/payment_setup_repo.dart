import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_event.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:lovoj/payment_setup/model/payment_setup_response_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:http_parser/http_parser.dart';

class PaymentSetupRepo {
  final DioClient dioClient;

  PaymentSetupRepo({required this.dioClient});

  Future<ApiResult<PaymentSetupResponseModel>?>? paymentSetup(
      PaymentAddEvent event) async {
    try {
      Map<String, dynamic> data = {};
      if (event.paypalNumber != null) {
        data = {
          "paypal": [
            {
              "paypalNumber": event.paypalNumber,
            }
          ]
        };
      }

      if (event.ibanNumber != null) {
        data = {
          "iban": [
            {
              "ibanNumber": event.ibanNumber,
            }
          ]
        };
      }

      if (event.accNumber != null &&
          event.accHolderName != null &&
          event.bankName != null &&
          event.ifscCode != null) {
        data = {
          "account": [
            {
              "accNumber": event.accNumber,
              "accHolderName": event.accHolderName,
              "bankName": event.bankName,
              "ifscCode": event.ifscCode,
            }
          ]
        };
      }

      if (event.upiNumber != null) {
        data = {
          "upi": [
            {
              "upiNumber": event.upiNumber,
            }
          ]
        };
      }

      if (event.qrCode != null) {
        data = {
          "qrCode": [
            {"qrCodeImage": event.qrCode}
          ]
        };
      }

      final response = await dioClient.post(
        ApiUrls.paymentSetup,
        bodyData: json.encode(data),
      );
      PaymentSetupResponseModel result =
          PaymentSetupResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      }
    }
  }

  Future<ApiResult<PaymentMethodListModel>?>? getPayments() async {
    try {
      var response = await dioClient.get(ApiUrls.getPaymentMethods);
      PaymentMethodListModel res =
          PaymentMethodListModel.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      }
    }
  }

  Future<ApiResult<String>?>? addPaymentQR(String file) async {
    try {
      FormData data = FormData();

      data.files.add(MapEntry(
          "adminQrImages",
          await MultipartFile.fromFile(file,
              contentType: MediaType('image', 'jpeg'))));
      var response =
          await dioClient.post(ApiUrls.addpaymentQrImage, bodyData: data);
      String res = response.data["AdminQrImages"][0]["QrPthotoUrl"][0][0];
      return ApiResult.success(res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      }
    }
  }
}
