import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/shop_product/model/product_role_model.dart';
import 'package:lovoj/shop_product/model/shop_product_model.dart';

class ShopProductRepo {
  final DioClient? dioClient;

  ShopProductRepo({required this.dioClient});

  Future<ApiResult<ShopProductModel?>?>? shopProduct({required String id}) async {
    try {
      final response = await dioClient?.get(ApiUrls.findFabricHomePage, queryParameters: {'id': id});

      final findFabricSearchData = ShopProductModel.fromJson(response?.data['fabrics'][0] ?? {});

      return ApiResult.success(findFabricSearchData);
    } catch (e) {
      if (e is SocketException) {
        return ApiResult.noInterNet();
      }

      return ApiResult.failure(NetworkExceptions.getDioException(Exception())!);
    }
  }

  Future<ApiResult<ProductRoleModel?>?>? roles({num targetNumber = 0, String id = ''}) async {
    try {
      final response = await dioClient?.post(
        ApiUrls.roleCombination,
        bodyData: {"requiredMeters": targetNumber, "id": id},
      );

      ProductRoleModel findFabricSearchData = ProductRoleModel();

      findFabricSearchData = ProductRoleModel.fromJson(response?.data ?? {});

      return ApiResult.success(findFabricSearchData);
    } on DioException catch (e) {
      log('ProductRoleModel Api Api $e');

      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }
}
