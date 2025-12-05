import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_bloc.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes/app_routes.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/custom_hook/use_interval.dart';
import 'package:lovoj/app/custom_hook/use_network.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/app/service_locator/service_locator.dart' as di;
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_bloc.dart';
import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
import 'package:lovoj/customer/bloc/customer_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/dashbord/bloc/dashboard_bloc.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/filter/bloc/filter_bloc.dart';
import 'package:lovoj/find_fabric/bloc/find_fabric_bloc.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_bloc.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/notification/bloc/notification_bloc.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_bloc.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/quality_control/bloc/quality_control_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/ready_made/bloc/ready_made_bloc.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/shop_product/bloc/shop_prodduct_bloc.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';
import 'package:lovoj/splash/bloc/splash_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/visit_store/store/bloc/visit_store_bloc.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:toastification/toastification.dart';

enum InternetStatus { connected, disconnected }

ValueNotifier<InternetStatus> internetStatus = ValueNotifier<InternetStatus>(InternetStatus.connected);
ValueNotifier<bool> isTablet = ValueNotifier<bool>(false);

class RootPage extends HookWidget {
  RootPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final netWorkState = useNetworkState();
    final tablet = useListenable(isTablet);
    final lifeCycle = useAppLifecycleState();

    Future<void> _performFlexibleUpdate() async {
      try {
        final result = await InAppUpdate.startFlexibleUpdate();
        if (result == AppUpdateResult.success) {
          debugPrint("Flexible update started successfully");
          await InAppUpdate.completeFlexibleUpdate();
          debugPrint("Flexible update completed");
        } else {
          debugPrint("Flexible update failed with result: $result");
        }
      } catch (e) {
        debugPrint("Flexible update error: ${e.toString()}");
      }
    }

    Future<void> checkForUpdate() async {
      try {
        final updateInfo = await InAppUpdate.checkForUpdate();

        if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
          debugPrint("Update Info----> ${updateInfo.availableVersionCode}");

          // Check if immediate update is allowed first
          if (updateInfo.immediateUpdateAllowed) {
            try {
              final result = await InAppUpdate.performImmediateUpdate();
              if (result == AppUpdateResult.success) {
                debugPrint("Application Updated Successfully");
              } else {
                debugPrint("Immediate update failed with result: $result");
              }
            } catch (e) {
              debugPrint("Immediate update error: ${e.toString()}");
              // Fall back to flexible update if immediate fails
              if (updateInfo.flexibleUpdateAllowed) {
                await _performFlexibleUpdate();
              }
            }
          }
          // If immediate not allowed but flexible is, try flexible
          else if (updateInfo.flexibleUpdateAllowed) {
            await _performFlexibleUpdate();
          }
        }
      } catch (e) {
        debugPrint("Error checking for update: ${e.toString()}");
        if (e is PlatformException && e.code == 'TASK_FAILURE') {
          debugPrint("Update not allowed due to device state");
          // You might want to show a message to the user here
        }
      }
    }

    Future<void> checkNetworkInternetAvilabilty() async {
      try {
        final result = await InternetAddress.lookup('www.google.com');
        if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
          internetStatus.value = InternetStatus.connected;
          internetStatus.notifyListeners();
        } else {
          internetStatus.value = InternetStatus.disconnected;
          internetStatus.notifyListeners();
        }
      } on SocketException catch (_) {
        internetStatus.value = InternetStatus.disconnected;
        internetStatus.notifyListeners();
      } catch (e) {
        debugPrint("Error checking internet: $e");
      }
    }

    void checkInternet() {
      if (netWorkState.fetched && netWorkState.connectivity == ConnectionState.none) {
        internetStatus.value = InternetStatus.disconnected;
        internetStatus.notifyListeners();
      } else {
        checkNetworkInternetAvilabilty();
      }
    }

    useInterval(() {
      checkInternet();
    }, const Duration(seconds: 1));

    useEffect(() {
      if (lifeCycle == AppLifecycleState.resumed) {
        Future.microtask(() async {
          final token = await SecureStorage().readSecureData(key: StorageKey.TOKEN);
          debugPrint("Token Refetched --> $token");
          DioClient dio = sl<DioClient>();
          dio.token = token;
          dio.dio.options.headers = {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer ${token}',
          };
        });
      }
      return null;
    }, [lifeCycle]);

    useEffect(() {
      Future.microtask(() async {
        tablet.value = await AppConstData.isTablet(context);
        try {
          AppsFlyerLink().start();
        } catch (e) {
          debugPrint("AppsFlyer Error $e");
        }

        if (Platform.isAndroid) {
          // Delay the update check to avoid conflicts with app startup
          Future.delayed(const Duration(seconds: 3), checkForUpdate);
        }
      });
      return () {};
    }, []);

    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => di.sl<SplashBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<AuthBlocBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<WorkerBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<FilterBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<AddFabricBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<HomeBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<FindFabricBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<ProfileBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<ShopProductBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<VisitStoreBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<QuickOrderBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<QuickOrderSetupBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<CustomerBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<MyOrderBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<AccessoriesSetupBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<ReadyMadeBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<ProductCubit>(),
          ),
          BlocProvider(
            create: (context) => di.sl<DrawerCubit>(),
          ),
          BlocProvider(
            create: (context) => di.sl<GlobalDataCubit>(),
          ),
          BlocProvider(
            create: (context) => di.sl<PaymentSetupBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<CutterBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<TaxCouponsBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<CscBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<NotificationBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<MasterTailorBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<LovojSetupBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<StylistBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<StitchingBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<OnBoardingWizardBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<QcBloc>(),
          ),
          BlocProvider(
            create: (context) => di.sl<DashboardBloc>(),
          ),
        ],

        // ScreenUtil error fixed
        child: ScreenUtilInit(
          designSize: tablet.value ? Size(640, 1024) : Size(390, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          useInheritedMediaQuery: false,
          builder: (context, child) => GestureDetector(
            onTap: () {
              ///Dismiss Keyboard if nothing is in focus
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: ToastificationWrapper(
              config: ToastificationConfig(
                applyMediaQueryViewInsets: true,
                alignment: Alignment.center,
                itemWidth: 340.w,
                animationDuration: Duration(milliseconds: 700),
              ),
              child: MaterialApp.router(
                restorationScopeId: AppConstData.APP_RESTORE_STATE_ID,
                locale: context.locale,
                title: 'Lovoj Business',
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSwatch().copyWith(
                    secondary: AppColor.black.withValues(alpha: 0.1),
                    primary: AppColor.pinkButton,
                  ),
                  useMaterial3: false,
                  textTheme: Typography.englishLike2021.apply(
                    fontSizeFactor: 1.sp,
                    displayColor: AppColor.black,
                    fontFamily: AppFont.poppins,
                    bodyColor: AppColor.black,
                  ),
                  bottomSheetTheme: BottomSheetThemeData(
                    dragHandleColor: Color(0xffd9d9d9),
                  ),
                  datePickerTheme: DatePickerThemeData(
                    backgroundColor: Colors.white,
                    headerBackgroundColor: AppColor.pinkButton,
                    rangePickerBackgroundColor: AppColor.pinkButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12.r,
                      ),
                    ),
                  ),
                ),
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      boldText: false,
                      textScaler: TextScaler.linear(1.0),
                    ),
                    child: FittedBox(
                      fit: BoxFit.fitHeight,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: Stack(
                          children: [
                            child ?? SizedBox(),
                            // ValueListenableBuilder(
                            //   valueListenable: internetStatus,
                            //   builder: (context, value, child) {
                            //     return value == InternetStatus.disconnected
                            //         ? NoInternetWidget(
                            //             onTryGain: checkInternet,
                            //           )
                            //         : SizedBox.shrink();
                            //   },
                            // )
                          ],
                        ),
                      ),
                    ),
                  );
                },
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                debugShowCheckedModeBanner: false,
                routerConfig: AppRoutes.router,
              ),
            ),
          ),
        ));
  }
}
