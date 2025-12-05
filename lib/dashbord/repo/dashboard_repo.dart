import 'package:dio/dio.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/customer/model/customer_list_model.dart';
import 'package:lovoj/dashbord/bloc/dashboard_state.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class DashboardRepo {
  final DioClient dio;

  DashboardRepo({required this.dio});

  Future<ApiResult<DashBoardGetDataState>> getDashboardData(String storeId) async {
    DashBoardGetDataState state = DashBoardGetDataState();
    try {
      final customerList = await dio.get(ApiUrls.settingCostomerList, queryParameters: {"storeId": storeId});
      if (customerList.statusCode == 200) {
        CustomerListModel customerListModel = CustomerListModel.fromJson(customerList.data);
        state = state.copyWith(totalCusotmers: customerListModel.totalCount);
      }
      final ordersList = await dio.get(ApiUrls.myOrderOrderList, queryParameters: {
        'page': 1,
        'limit': 20,
        "active": true,
      });
      if (ordersList.statusCode == 200) {
        MyOrderListModel myOrders = MyOrderListModel.fromJson(ordersList.data);
        state = state.copyWith(totalOrders: (myOrders.onlineCustomers?.length ?? 0) + (myOrders.offlineCustomers?.length ?? 0));
        state = state.copyWith(myOrders: myOrders);
      }
      return ApiResult.success(state);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['erroe']));
    }
  }
}
