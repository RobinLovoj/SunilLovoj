import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/notification/model/notification_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class NotificationRepo {
  final DioClient dioClient;
  NotificationRepo({required this.dioClient});

  Future<ApiResult<NotificationGetModel>?>? getNotifications(int page) async {
    try {
      var response = await dioClient.get(ApiUrls.notifications, queryParameters: {'page': page});
      NotificationGetModel result = NotificationGetModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }
}
