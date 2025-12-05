// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: unused_local_variable

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';

import 'package:lovoj/filter/bloc/filter_event.dart';
import 'package:lovoj/filter/model/search_filter_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class FilterRepo {
  DioClient dioClient;
  FilterRepo({
    required this.dioClient,
  });

  Future<ApiResult<GetFabricModel>?>? filter({
    FilterProductEvent? addUserLoginEvent,
  }) async {
    List<GetFabricModel>? filterListData;

    try {
      final response = await dioClient.get(
        options: Options(headers: {'token': 'cont'}),
        ApiUrls.filterRoutes,
      );

      final posts = GetFabricModel.fromJson(response.data);

      // List<FilterModel> posts = [];

      // if (response?.data is List) {
      //   posts = (response?.data as List)
      //       .map((model) => FilterModel.fromJson(model as Map<String, dynamic>))
      //       .toList();
      // } else if (response?.data is Map<String, dynamic>) {
      //   posts = [FilterModel.fromJson(response?.data as Map<String, dynamic>)];
      // }

      return ApiResult.success(posts);
    } on Exception catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<SearchFilterModel>?>? searchFilter({
    required FilterSearchEvent? filterSearchEvent,
  }) async {
    try {
      final response = await dioClient.get(
        '/fabric/getfabric?search=${filterSearchEvent?.search}&page=${filterSearchEvent?.page}',
      );
      final searchFilterData = SearchFilterModel.fromJson(response.data as Map<String, dynamic>);
      return ApiResult.success(searchFilterData);
    } on Exception catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }
}
