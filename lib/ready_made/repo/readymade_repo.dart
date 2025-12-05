import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/ready_made/bloc/ready_made_event.dart';
import 'package:lovoj/ready_made/model/ready_made_add_response.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:http_parser/http_parser.dart';

class ReadyMadeRepo {
  final DioClient dioClient;

  ReadyMadeRepo({required this.dioClient});

  Future<ApiResult<ReadyMadeSetupAddResponse>?>? add(ReadyMadeAddEvent event) async {
    try {
      FormData data = FormData.fromMap({
        'gender': event.gender,
        'productName': event.productName,
        'productNumber': event.productNumber,
        'productPrice': event.productPrice,
        'HSN_SAC_Code': event.sacCode,
        'Product_Description': event.description,
        'productType': event.productCategory,
        'location': event.location,
        'productDiscount': event.productDiscount,
        'productColor': event.productColor,
        'fabricUse': event.fabricUse,
      });

      for (var item in event.sizes) {
        data.fields.add(MapEntry('Size[0][${item.sizeName}]', item.sizeQuantity.isNotEmpty ? item.sizeQuantity : '0'));
      }

      if (event.productImage.isNotEmpty) {
        for (var img in event.productImage) {
          if ((!img.startsWith('http') || !img.startsWith('https')) && img.trim().isNotEmpty) {
            data.files.add(MapEntry(
                'ReadymadeProductImage', await MultipartFile.fromFile(img, contentType: MediaType('image', 'jpeg'))));
          }
        }
      }

      final response = event.isUpdate
          ? await dioClient.patch(
              "${ApiUrls.quickOrderSetupReadyMadeUpdate}${event.id}",
              data: data,
            )
          : await dioClient.post(
              ApiUrls.quickOrderSetupReadyMade,
              bodyData: data,
            );
      ReadyMadeSetupAddResponse result = ReadyMadeSetupAddResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ReadyMadeSetupGallary>?>? getgallary(String storeId, int page, String? search) async {
    try {
      var data = {
        "storeId": storeId,
        "page": page,
      };
      if (search != null) {
        data['search'] = search;
      }
      var response = await dioClient.get("${ApiUrls.quickOrderSetupReadymadeGallery}", queryParameters: data);

      ReadyMadeSetupGallary result = ReadyMadeSetupGallary.fromJson(response.data);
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

  Future<ApiResult<String>> deleteReadymade(String id) async {
    try {
      var response = await dioClient.delete("${ApiUrls.deleteReadymade}$id");

      return ApiResult.success(response.data['message']);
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
}
