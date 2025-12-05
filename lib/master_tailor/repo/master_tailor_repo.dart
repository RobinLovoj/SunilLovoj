import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/master_tailor/model/maste_tailor_accept_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_alteration_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_orders_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_task_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_toggle_model.dart';
import 'package:lovoj/master_tailor/model/mt_search_pid_response_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class MasterTailorRepo {
  final DioClient dio;
  MasterTailorRepo({required this.dio});

  Future<ApiResult<MasterTaskResponseModel>?>? getMasterWholeDetails(int page) async {
    try {
      var response = await dio.get(ApiUrls.workerNOtAssigned, queryParameters: {'page': page});
      MasterTaskResponseModel result = MasterTaskResponseModel.fromJson(response.data);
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

  Future<ApiResult<MasterTailorOrdersModel>?>? ordersApi(bool status, int page) async {
    try {
      var response = await dio.post('${ApiUrls.workerOrdersApi}$status&page=$page');
      MasterTailorOrdersModel result = MasterTailorOrdersModel.fromJson(response.data);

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

  Future<ApiResult<MasterTailorAcceptModel>?> acceptTask(
      String id, String productId, MasterTailorToggleModel toggle) async {
    try {
      Map<String, dynamic> body = {};

      if (toggle.status != null) {
        body = {
          "status": toggle.status,
          "id": id,
          "productId": productId,
          "qr_scan_by": {"mastertailor": true, "cutter": false,}
        };
        if (toggle.status == 'Completed') {
          body = {
            "status": toggle.status,
            "id": id,
            "productId": productId,
            "workVideo": toggle.workerVideo ?? 'NA',
            "workPhoto": toggle.workerPhoto ?? 'NA',
            "qr_scan_by": {"mastertailor": true, "cutter": false,}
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
            "qr_scan_by": {"mastertailor": true, "cutter": false,}
          };
          if (toggle.problemStatements!.isNotEmpty) {
            body = {
              "status": toggle.status,
              "problem": toggle.problem,
              "id": id,
              "workVideo": toggle.workerVideo ?? 'NA',
              "workPhoto": toggle.workerPhoto ?? 'NA',
              "productId": productId,
              "qr_scan_by": {"mastertailor": true, "cutter": false,},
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
      MasterTailorAcceptModel result = MasterTailorAcceptModel.fromJson(response.data);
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

  Future<ApiResult<MasterTailorQrCodeResponseModel>?> qrCodeScanApi(String id) async {
    try {
      var response = await dio.get('${ApiUrls.masterTailorQrCodeApi}$id');

      if (response.data is String) {
        // If it's a string, try to parse it as JSON
        try {
          Map<String, dynamic> parsedData = json.decode(response.data);
          MasterTailorQrCodeResponseModel result = MasterTailorQrCodeResponseModel.fromJson(parsedData);
          return ApiResult.success(result);
        } catch (e) {
          return ApiResult.failure(NetworkExceptions.unexpectedError());
        }
      } else if (response.data is Map<String, dynamic>) {
        // It's already a Map, use it directly
        Map<String, dynamic> responseData = response.data;

        // Check if the API returned success: false
        if (responseData["success"] == false) {
          return ApiResult.failure(NetworkExceptions.notFound(responseData["message"] ?? "Product not found"));
        }

        MasterTailorQrCodeResponseModel result = MasterTailorQrCodeResponseModel.fromJson(responseData);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.unexpectedError());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound("Product not found"));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

// Master Tailor Search Pid
  Future<ApiResult<MtPidSearchResponseModel>?> searchByPid(String pid) async {
    try {
      final response = await dio.get(
        ApiUrls.masterTailorSearchByPidApi,
        queryParameters: {'search': pid},
      );

      final result = MtPidSearchResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound("Product not found"));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

// Master Tailor Alteration

  Future<ApiResult<MasterTailorAlterationResponseModel>?>? getMasterAlterationWholeDetails(int page) async {
    try {
      var response = await dio.get(ApiUrls.workerAltreationNotassigneds, queryParameters: {'page': page});
      MasterTailorAlterationResponseModel result = MasterTailorAlterationResponseModel.fromJson(response.data);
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
