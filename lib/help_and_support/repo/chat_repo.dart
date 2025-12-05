import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/help_and_support/modal/chat_modal.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class ChatRepo {
  final DioClient dioClient;
  ChatRepo({
    required this.dioClient,
  });

  Future<ApiResult<FabricModuleChatModal?>?>? findFabricHomePage(
      String? filterItem) async {
    try {
      print("Filter Applied ${filterItem}");
      final response = await dioClient.get(
        "${ApiUrls.chatApi}$filterItem",
      );

      final homeModel =
          FabricModuleChatModal.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(homeModel);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.notFound(
          e.response?.data['message'] ??
              e.response?.data['error'] ??
              'Not Found'));
    }
  }
}
