import 'package:dio/dio.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class QuickOrderProductRepo {
  final DioClient dioClient;
  
  QuickOrderProductRepo({required this.dioClient});

  Future<ApiResult<Map<String, dynamic>>> addProduct({
    required String name,
  }) async {
    try {
      final response = await dioClient.post(
        '/Setups/admin_add-product',
        bodyData: {
          'name': name,
        },
      );

      return ApiResult.success(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return ApiResult.failure(
          NetworkExceptions.unauthorizedRequest('Authentication failed. Please login again.')
        );
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
          NetworkExceptions.badRequest()
        );
      } else if (e.response?.statusCode == 500) {
        return ApiResult.failure(
          NetworkExceptions.internalServerError()
        );
      } else {
        return ApiResult.failure(
          NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error'] ?? 'Failed to add product. Please try again.'
          )
        );
      }
    } catch (e) {
      return ApiResult.failure(
        NetworkExceptions.defaultError('Unexpected error occurred: ${e.toString()}')
      );
    }
  }
} 