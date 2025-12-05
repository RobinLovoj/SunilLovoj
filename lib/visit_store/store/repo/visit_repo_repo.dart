import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class VisitStoreRepo {
  final DioClient dioClient;

  VisitStoreRepo({required this.dioClient});

  Future<ApiResult<StoreModel?>?>? storeData({
      required String storeId}) async {
    try {
      final response = await dioClient.get(
        '/auth/stores?storeNumber=$storeId',
      );

      final homeModel = StoreModel.fromJson(
          response.data['stores'][0] as Map<String, dynamic>);

      return ApiResult.success(homeModel);
    } on DioException catch (e) {
      // Handle Dio-specific errors
      if (e.error is SocketException) {
        return ApiResult.noInterNet();
      } else {
        // Handle other Dio-related errors
        log('DioError: $e');
      }
    } on Exception catch (e) {
      // Handle other non-Dio exceptions
      log('Exception: $e');
    } catch (e) {
      // Handle any other unhandled exceptions
      log('Error: $e');
    }

    return ApiResult.failure(NetworkExceptions.badRequest());
  }
}
