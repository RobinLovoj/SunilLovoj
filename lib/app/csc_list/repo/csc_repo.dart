import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/app/csc_list/model/csc_model.dart';
import 'package:lovoj/app/csc_list/model/geo_code_reverse_model.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CscRepo {
  DioClient dioClient;
  CscRepo({required this.dioClient});

  Future<ApiResult<List<CscModel>>?>? countryState() async {
    try {
      Dio dio = Dio();
      final response = await dio.get(
        ApiUrls.countryStateList,
      );

      List<CscModel> res = [];
      for (var item in response.data) {
        res.add(CscModel.fromJson(item));
      }

      return ApiResult.success(res);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<GeoCodeReverseModel>?>? fullAddress(
      String latitude, String longitude) async {
    try {
      var headers = {'Accept-Language': 'en_US'};
      Dio dio = Dio();
      final response = await dio.request(
        '${ApiUrls.fullAddressList}lat=$latitude&lon=$longitude&format=json',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      GeoCodeReverseModel result = GeoCodeReverseModel.fromJson(response.data);

      print(result.toJson());

      return ApiResult.success(result);
    } on DioException catch (e) {
      debugPrint("Error in API --> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error']));
      }
    }
  }
}
