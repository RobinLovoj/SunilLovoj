import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:lovoj/cutter/model/cutter_toggle_model.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/quality_control/model/qc_alteration_mode.dart';
import 'package:lovoj/quality_control/model/qc_ongoing_model.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_response.dart';
import 'package:lovoj/quality_control/model/qc_toggle_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class QualityControlRepo {
  final DioClient dio;
  QualityControlRepo({required this.dio});

  Future<ApiResult<QualityControlTaskResponseModel>?>? getNotAssingedTasks(int page) async {
    try {
      var response = await dio.get(ApiUrls.workerNOtAssigned, queryParameters: {'page': page});
      QualityControlTaskResponseModel result = QualityControlTaskResponseModel.fromJson(response.data);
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

  Future<ApiResult<QCToggleResponseModel>?> acceptTask(String id, String productId, CutterToggleModel toggle) async {
    try {
      Map<String, dynamic> body = {};

      if (toggle.status != null) {
        body = {
          "status": toggle.status,
          "id": id,
          "productId": productId,
          "workVideo": [],
          "workPhoto": [],
        };
        if (toggle.problem != null && toggle.problemStatements != null) {
          body = {
            "status": toggle.status,
            "problem": toggle.problem,
            "id": id,
            "productId": productId,
            "workVideo": [],
            "workPhoto": [],
          };
          if (toggle.problemStatements!.isNotEmpty) {
            body = {
              "status": toggle.status,
              "problem": toggle.problem,
              "id": id,
              "productId": productId,
              "workVideo": [],
              "workPhoto": [],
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
      QCToggleResponseModel result = QCToggleResponseModel.fromJson(response.data);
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

  Future<ApiResult<QCOrdersModel>?>? ordersApi(bool status, int page) async {
    try {
      var response = await dio.post('${ApiUrls.workerOrdersApi}$status&page=$page');
      QCOrdersModel result = QCOrdersModel.fromJson(response.data);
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

  Future<ApiResult<QcPassFailResponse>?>? passFail(QcPassFailModel req) async {
    try {
      var response = await dio.post(ApiUrls.qcPassFailLog, bodyData: jsonEncode(req.toJson()));
      if (response.data is String) {
        return ApiResult.failure(NetworkExceptions.notFound(response.data));
      }
      QcPassFailResponse result = QcPassFailResponse.fromJson(response.data);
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

  Future<ApiResult<QCAlterationResponseModel>?>? getQCAlterationWholeDetails(int page) async {
    try {
      var response = await dio.get(ApiUrls.workerAltreationNotassigneds, queryParameters: {'page': page});
      QCAlterationResponseModel result = QCAlterationResponseModel.fromJson(response.data);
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
