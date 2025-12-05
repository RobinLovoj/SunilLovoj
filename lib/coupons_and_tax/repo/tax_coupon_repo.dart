import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
import 'package:lovoj/coupons_and_tax/model/tax_response_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class TaxCouponRepo {
  final DioClient dio;
  TaxCouponRepo({required this.dio});

  Future<ApiResult<TaxResponseModel>>? getTaxDetails() async {
    try {
      var response = await dio.get(ApiUrls.taxGetDetails);
      TaxResponseModel result = TaxResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<TaxResponseModel>?>? addTax(AddTaxEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.addTax,
        bodyData: json.encode(event.taxRequestModel.toJson()),
      );

      TaxResponseModel result = TaxResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message']));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message']));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }
}
