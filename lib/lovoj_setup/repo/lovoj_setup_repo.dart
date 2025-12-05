import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/lovoj_setup/model/lovoj_setup_reponse.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';

class LovojSetupRepo {
  final DioClient dio;
  LovojSetupRepo({required this.dio});

  Future<ApiResult<LovojSetupReponse>> apply(String storeId) async {
    try {
      final response = await dio.put(ApiUrls.lovojSetupApply + storeId);

      LovojSetupReponse result = LovojSetupReponse.fromJson(response.data);

      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(e.response?.data['message'] ?? e.response?.data['error']);
    }
  }
}
