import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_event.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_add_response.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class AccessoriesSetupRepo {
  final DioClient dio;
  AccessoriesSetupRepo({required this.dio});

  Future<ApiResult<AccessoriesSetupAddResponse>?>? add(AccessoriesSetupAddEvent event) async {
    try {
      FormData data = FormData.fromMap(
        {
          'gender': event.gender,
          'productName': event.productName,
          'Quantity': event.quantity,
          'accessoriesPrice': event.productPrice,
          'accessoriesNumber': event.productNumber,
          'HSN_SAC_Code': event.sacCode,
          'Product_Description': event.description,
        },
      );

      if (event.productImage.isNotEmpty) {
        for (var img in event.productImage) {
          if ((!img.startsWith('http') || !img.startsWith('https')) && img.trim().isNotEmpty) {
            data.files.add(MapEntry('ReadymadeAccessoriesImage',
                await MultipartFile.fromFile(img, contentType: MediaType('image', 'jpeg'))));
          }
        }
      }

      final response = event.isUpdate
          ? await dio.patch(
              "${ApiUrls.quickOrderSetupAccessoriesUpdate}${event.id}",
              data: data,
            )
          : await dio.post(
              ApiUrls.quickOrderSetupAccessories,
              bodyData: data,
            );

      AccessoriesSetupAddResponse result = AccessoriesSetupAddResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<AccessoriesSetupGallary>?>? getgallary(String storeId, int page, String? search) async {
    try {
      var data = {
        "storeId": storeId,
        "page": page,
      };

      if (search != null) {
        data['search'] = search;
      }
      var response = await dio.get(ApiUrls.quickOrderSetupAccessoriesgallery, queryParameters: data);
      AccessoriesSetupGallary result = AccessoriesSetupGallary.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      }
    }
  }

  Future<ApiResult<String>> deleteAccessories(String id) async {
    try {
      var response = await dio.delete("${ApiUrls.deleteAccessories}$id");

      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }
}
