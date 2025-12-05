import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/cutter/model/cutter_fabric_Search_model.dart';
import 'package:lovoj/cutter/model/cutter_inprogress_model.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/cutter/model/cutter_toggle_model.dart';
import 'package:lovoj/cutter/model/cutter_toggle_reponse.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart' as di;
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CutterRepo {
  final DioClient dio;
  CutterRepo({required this.dio});

  Future<ApiResult<CutterOrdersModel>?>? ordersApi(bool status, int page) async {
    try {
      var response = await dio.post('${ApiUrls.workerOrdersApi}$status&page=$page');
      CutterOrdersModel result = CutterOrdersModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<CutterResponseModel>?>? getCutterWholeDetails(int page) async {
    try {
      final login = di.sl<GlobalDataCubit>().loginModel;
      final userStoreType = login?.user?.storeType?.trim().toLowerCase();
      final workerStoreType = login?.worker?.storeType?.trim().toLowerCase();
      final isFabricContext = (userStoreType == 'fabric') || (workerStoreType == 'fabric') || (login?.user?.fabricStatus == true);

      final Map<String, dynamic> params = {'page': page};
      if (isFabricContext) {
        params['flag'] = 'true';
      }

      var response = await dio.get(ApiUrls.workerNOtAssigned, queryParameters: params);
      CutterResponseModel result = CutterResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      }
    }
  }

  Future<ApiResult<CutterToggleResponseModel>?> acceptTask(
      String id, String productId, CutterToggleModel toggle) async {
    try {
      Map<String, dynamic> body = {};

      if (toggle.status != null) {
        body = {
          "status": toggle.status,
          "id": id,
          "productId": productId,
        };
        if (toggle.problem != null && toggle.problemStatements != null) {
          body = {
            "status": toggle.status,
            "problem": toggle.problem,
            "id": id,
            "productId": productId,
          };
          if (toggle.problemStatements!.isNotEmpty) {
            body = {
              "status": toggle.status,
              "problem": toggle.problem,
              "id": id,
              "productId": productId,
              "problemStatements": [
                toggle.problemStatements![0].notEnough != null
                    ? {
                        "notEnough": "true",
                        "quantity": toggle.problemStatements![0].quantity,
                      }
                    : toggle.problemStatements![0].notFound != null
                        ? {"notFound": true}
                        : {
                            "Other": true,
                            "voicerecording": "There is an issue with the order. Please check.",
                          },
              ],
            };
          }
        }
      }

      var response = await dio.put(
        ApiUrls.workerAccept,
        data: json.encode(body),
      );
      CutterToggleResponseModel result = CutterToggleResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      }
    }
  }

  Future<ApiResult<CutterSearchFabric?>?>? dashNumber({required String dashNumber}) async {
    try {
      final response = await dio.get(
        '${ApiUrls.findFabricSearch}$dashNumber',
      );

      CutterSearchFabric findFabricSearchData = CutterSearchFabric.fromJson(response.data ?? {});

      return ApiResult.success(findFabricSearchData);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<String>> updateFabric(String dashNumber, String roll, String rollLength) async {
    try {
      debugPrint("Update Fabric DATA ---> ${json.encode({
            "fabDashNumber": dashNumber,
            "rollIdentity": roll,
            "rollLength": rollLength,
          })}");
      final response = await dio.put(
        ApiUrls.cuttrUpdateFabric,
        data: json.encode({
          "fabDashNumber": dashNumber,
          "rollIdentity": roll,
          "rollLength": rollLength,
        }),
      );

      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }
}
