import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class UploadShortsRepo {
  final DioClient dio;
  UploadShortsRepo({required this.dio});

  Future<ApiResult<bool>> uploadShort({
    required String videoPath,
    required String storeId,
    required String storeNumber,
    required String storeName,
    String? storeImage,
    String? description,
    required Function(int progress) onUpload,
  }) async {
    try {
      debugPrint("Uploading Video $videoPath ${videoPath.split(".").last}");
      String? fileurl;
      FormData body = FormData();
      body.files.add(MapEntry("adminFabricsImage",
          await MultipartFile.fromFile(videoPath, contentType: MediaType('video', '${videoPath.split(".").last}'))));
      try {
        final imageres = await dio.post(
          ApiUrls.universalImageUpload,
          bodyData: body,
          onSendProgress: (count, total) {
            onUpload(((count / total) * 100).round());
          },
        );
        fileurl = imageres.data['Images'][0]['adminFabricsImage'][0][0];
        final response = await dio.post(
          ApiUrls.uploadShort,
          bodyData: jsonEncode(
            {
              "storeId": storeId,
              "storeNumber": storeNumber,
              "storeName": storeName,
              "storeImage": storeImage,
              "description": description,
              "lovojShorts": [
                "${fileurl?.replaceAll("lovojs3.s3.ap-south-1.amazonaws.com", "d12hs8wunnl6k1.cloudfront.net")}"
              ]
            },
          ),
        );
        return ApiResult.success((response.statusCode == 201 || response.statusCode == 200) ? true : false);
        // return ApiResult.success(false);
      } catch (e) {
        debugPrint("Error $e");
        return ApiResult.success(false);
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }
}
