import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/stitiching/model/stitching_accept_model.dart';
import 'package:lovoj/stitiching/model/stitching_alteration_response_model.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/model/stitching_orders_model.dart';
import 'package:lovoj/stitiching/model/stitiching_toggle_model.dart';

class StitchingRepo {
  DioClient dioClient;
  StitchingRepo({
    required this.dioClient,
  });

  Future<ApiResult<StitchingAvailableModel>?>? available(int page) async {
    try {
      var response = await dioClient.get(ApiUrls.workerNOtAssigned, queryParameters: {'page': page});
      StitchingAvailableModel result = StitchingAvailableModel.fromJson(response.data);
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

  Future<ApiResult<StitchingAcceptModel>> acceptTask(String id, String productId, StitchingToggleModel toggle) async {
    try {
      Map<String, dynamic> body = {};

    
      if (toggle.status != null) {
        body = {
          "status": toggle.status,
          "id": id,
          "productId": productId,
        };

        if (toggle.status == 'Completed') {
          body = {
            "status": toggle.status,
            "id": id,
            "productId": productId,
            "workVideo": toggle.workerVideo ?? 'NA',
            "workPhoto": toggle.workerPhoto ?? 'NA',
          };
        }

        if (toggle.problem != null && toggle.problemStatements != null) {
          body = {
            "status": toggle.status,
            "problem": toggle.problem,
            "id": id,
            "workVideo": toggle.workerVideo ?? 'NA',
            "workPhoto": toggle.workerPhoto ?? 'NA',
            "productId": productId,
          };

          if (toggle.problemStatements!.isNotEmpty) {
            body = {
              "status": toggle.status,
              "problem": toggle.problem,
              "id": id,
               "workVideo": toggle.workerVideo ?? 'NA',
            "workPhoto": toggle.workerPhoto ?? 'NA',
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

      var response = await dioClient.put(
        ApiUrls.workerAccept,
        data: json.encode(body),
      );
      StitchingAcceptModel result = StitchingAcceptModel.fromJson(response.data);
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

  Future<ApiResult<StitchingOrdersModel>?>? ordersApi(bool status, int page) async {
    try {
      var response = await dioClient.post('${ApiUrls.workerOrdersApi}$status&page=$page');
      StitchingOrdersModel result = StitchingOrdersModel.fromJson(response.data);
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

  Future<ApiResult<StitchingAlterationResponseModel>?>? getStitchingAlterationWholeDetails(int page) async {
    try {
      var response = await dioClient.get(ApiUrls.workerAltreationNotassigneds, queryParameters: {'page': page});
      StitchingAlterationResponseModel result = StitchingAlterationResponseModel.fromJson(response.data);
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
}
