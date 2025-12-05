import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_fabric_home_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class FindFabricRepo {
  final DioClient dioClient;
  FindFabricRepo({
    required this.dioClient,
  });

  Future<ApiResult<FindFabricHomeModel?>?>? findFabricHomePage(String? filterItem) async {
    try {
      print("Filter Applied ${filterItem}");
      final response = await dioClient.get(
        "${ApiUrls.findFabricHomePage}$filterItem",
      );

      final homeModel = FindFabricHomeModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(homeModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<FindFabricSearchProductModel?>?>? searchProduct({required String dashNumber}) async {
    try {
      final response = await dioClient.get(ApiUrls.findFabricHomePage, queryParameters: {'search': dashNumber});

      final findFabricSearchData = FindFabricSearchProductModel.fromJson(response.data ?? {});

      return ApiResult.success(findFabricSearchData);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<FindFabricSearchProductModel?>?>? searchORfilter(
      {String? dashNumber, String? filterItem, required int page}) async {
    try {
      String endPoint = ApiUrls.findFabricHomePage;
      if (filterItem != null && filterItem.replaceAll(" ", "").isNotEmpty) {
        endPoint += filterItem;
      }

      Map<String, dynamic> query = {"page": page};
      if (dashNumber != null && dashNumber.replaceAll(" ", "").isNotEmpty) {
        query['search'] = dashNumber;
      }
      final response = await dioClient.get(endPoint, queryParameters: query);

      final findFabricSearchData = FindFabricSearchProductModel.fromJson(response.data ?? {});

      return ApiResult.success(findFabricSearchData);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StoreModel>> getStoreDetails(String storeNumber) async {
    try {
      final response = await dioClient.get('/auth/stores', queryParameters: {'search': storeNumber});

      StoreModel findFabricSearchData = StoreModel.fromJson(
          response.data['stores'] != null && response.data['stores']!.isNotEmpty ? response.data['stores'][0] : {});

      return ApiResult.success(findFabricSearchData);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }
}
