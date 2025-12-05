import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/repo/cutter_repo.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_bloc.dart';
import 'package:lovoj/accessories_settings/repo/accessories_setup_repo.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/csc_list/repo/csc_repo.dart';
import 'package:lovoj/app/app_contact_picker/contact_picker.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/data_constant/app_path_provider.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/login_repo/login_repo.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_bloc.dart';
import 'package:lovoj/auth/presentation/sign_up/sign_up_repo/sign_up_repo.dart';
import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
import 'package:lovoj/coupons_and_tax/repo/tax_coupon_repo.dart';
import 'package:lovoj/customer/bloc/customer_bloc.dart';
import 'package:lovoj/customer/repo/customer_repo.dart';
import 'package:lovoj/dashbord/bloc/dashboard_bloc.dart';
import 'package:lovoj/dashbord/repo/dashboard_repo.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/repo/add_fabric_repo.dart';
import 'package:lovoj/filter/bloc/filter_bloc.dart';
import 'package:lovoj/filter/repo/filter_repo.dart';
import 'package:lovoj/find_fabric/bloc/find_fabric_bloc.dart';
import 'package:lovoj/find_fabric/repo/find_fabric_repo.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/repo/home_repo.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_bloc.dart';
import 'package:lovoj/lovoj_setup/repo/lovoj_setup_repo.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_bloc.dart';
import 'package:lovoj/master_tailor/repo/master_tailor_repo.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/repo/my_order_repo.dart';
import 'package:lovoj/notification/bloc/notification_bloc.dart';
import 'package:lovoj/notification/repo/notification_repo.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_bloc.dart';
import 'package:lovoj/payment_setup/repo/payment_setup_repo.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/repo/profile_repo.dart';
import 'package:lovoj/quality_control/bloc/quality_control_bloc.dart';
import 'package:lovoj/quality_control/repo/quality_control_repo.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/repo/quick_order_repo.dart';
import 'package:lovoj/quick_order/repo/quick_order_product_repo.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/repo/quick_order_setup_repo.dart';
import 'package:lovoj/ready_made/bloc/ready_made_bloc.dart';
import 'package:lovoj/ready_made/repo/readymade_repo.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/log_interceptor/log_interceptor_custom.dart';
import 'package:lovoj/root/root_infrastructure/log_interceptor/pretty_log_interceptor.dart';
import 'package:lovoj/shop_product/bloc/shop_prodduct_bloc.dart';
import 'package:lovoj/shop_product/repo/shop_product_repo.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';
import 'package:lovoj/splash/bloc/splash_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/repo/stitching_repo.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/repo/stylist_repo.dart';
import 'package:lovoj/upload_video/repo/upload_shorts_repo.dart';
import 'package:lovoj/visit_store/store/bloc/visit_store_bloc.dart';
import 'package:lovoj/visit_store/store/repo/visit_repo_repo.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/repo/add_user_repo.dart';

final sl = GetIt.instance;

Future<void> homeServiceLocator() async {
  print("Createing GetIt Instance -->");
  await AppPathProvider.initPath();
  // External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());
  // Pretty Log Interceptor
  sl.registerLazySingleton(() => PrettyLogInterceptor(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 120,
        enabled: kDebugMode,
        // Skip logging for stepper API (orderInfo endpoint) to reduce log noise
        filter: (options, args) {
          final path = options.path.toLowerCase();
          // Skip logging for /designer/orderInfo endpoint (stepper polling API)
          if (path.contains('/designer/orderinfo')) {
            return false;
          }
          return true;
        },
      ));
  sl.registerLazySingleton(() => ContactPicker());

  // Core
  sl.registerLazySingleton(() => DioClient(ApiUrls.baseUrl, sl(), logInterceptor: sl()));
  sl.registerLazySingleton(() => GlobalDataCubit());

  // Repo
  sl.registerLazySingleton(() => LoginRepo(dioClient: sl()));
  sl.registerLazySingleton(() => SignUpRepo(dioClient: sl()));
  sl.registerLazySingleton(() => ProfileRepo(dioClient: sl()));
  sl.registerLazySingleton(() => HomeRepo(dioClient: sl()));
  sl.registerLazySingleton(() => AddFabricRepo(dioClient: sl()));
  sl.registerLazySingleton(() => FilterRepo(dioClient: sl()));
  sl.registerLazySingleton(() => FindFabricRepo(dioClient: sl()));
  sl.registerLazySingleton(() => QuickOrderRepo(dio: sl()));
  sl.registerLazySingleton(() => QuickOrderProductRepo(dioClient: sl()));
  sl.registerLazySingleton(() => QuickOrderSetupRepo(dio: sl()));
  sl.registerLazySingleton(() => VisitStoreRepo(dioClient: sl()));
  sl.registerLazySingleton(() => WorkerRepo(dioClient: sl()));
  sl.registerLazySingleton(() => ShopProductRepo(dioClient: sl()));
  sl.registerLazySingleton(() => CustomerRepo(dioClient: sl()));
  sl.registerLazySingleton(() => AccessoriesSetupRepo(dio: sl()));
  sl.registerLazySingleton(() => ReadyMadeRepo(dioClient: sl()));
  sl.registerLazySingleton(() => MyOrderRepo(dio: sl()));
  sl.registerLazySingleton(() => PaymentSetupRepo(dioClient: sl()));
  sl.registerLazySingleton(() => CutterRepo(dio: sl()));
  sl.registerLazySingleton(() => TaxCouponRepo(dio: sl()));
  sl.registerLazySingleton(() => CscRepo(dioClient: sl()));
  sl.registerLazySingleton(() => NotificationRepo(dioClient: sl()));
  sl.registerLazySingleton(() => MasterTailorRepo(dio: sl()));
  sl.registerLazySingleton(() => LovojSetupRepo(dio: sl()));
  sl.registerLazySingleton(() => StylistRepo(dioClient: sl()));
  sl.registerLazySingleton(() => StitchingRepo(dioClient: sl()));
  sl.registerLazySingleton(() => QualityControlRepo(dio: sl()));
  sl.registerLazySingleton(() => UploadShortsRepo(dio: sl()));
  sl.registerLazySingleton(() => DashboardRepo(dio: sl()));

  // Bloc
  sl.registerFactory(() => SplashBloc());
  sl.registerFactory(() => AuthBlocBloc(loginRepo: sl(), signUpRepo: sl(), profileRepo: sl()));
  sl.registerFactory(() => HomeBloc(homeRepo: sl()));
  sl.registerFactory(() => FindFabricBloc(findFabricHomeRepo: sl()));
  sl.registerFactory(() => FilterBloc(filter: sl()));
  sl.registerFactory(() => ProfileBloc(profileRepo: sl()));
  sl.registerFactory(() => AddFabricBloc(addFabricRepo: sl()));
  sl.registerFactory(() => WorkerBloc(workerRepo: sl()));
  sl.registerFactory(() => QuickOrderBloc(qkCustomerRepo: sl()));
  sl.registerFactory(() => QuickOrderSetupBloc(qkcRepo: sl()));
  sl.registerFactory(() => MyOrderBloc(myOrderRepo: sl()));
  sl.registerFactory(() => VisitStoreBloc(homeRepo: sl()));
  sl.registerFactory(() => ShopProductBloc(productRepo: sl()));
  sl.registerFactory(() => CustomerBloc(customerRepo: sl()));
  sl.registerFactory(() => AccessoriesSetupBloc(acRepo: sl()));
  sl.registerFactory(() => ReadyMadeBloc(readyrepo: sl()));
  sl.registerFactory(() => PaymentSetupBloc(paymentRepo: sl()));
  sl.registerFactory(() => CutterBloc(cutterRepo: sl()));
  sl.registerFactory(() => TaxCouponsBloc(taxCouponRepo: sl()));
  sl.registerFactory(() => CscBloc(cscListRepo: sl()));
  sl.registerFactory(() => NotificationBloc(notificationRepo: sl()));
  sl.registerFactory(() => MasterTailorBloc(masterTailorRepo: sl()));
  sl.registerFactory(() => LovojSetupBloc(lovjRepo: sl()));
  sl.registerFactory(() => StylistBloc(stylistRepo: sl()));
  sl.registerFactory(() => StitchingBloc(stitchingRepo: sl()));
  sl.registerFactory(() => OnBoardingWizardBloc(profileRepo: sl()));
  sl.registerFactory(() => QcBloc(qcRepo: sl()));
  sl.registerFactory(() => DashboardBloc(repo: sl()));

  // Cubit
  sl.registerFactory(() => ProductCubit());
  sl.registerFactory(() => DrawerCubit(isOpenDrawer: false));

  //Deafult States
  sl.registerLazySingleton(() => NavigationService());

  print("<--- Creation GetIt Instance Complete");
}

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  Future<dynamic> navigateTo(String routeName) {
    return navigatorKey.currentState!.pushNamed(routeName);
  }
}
