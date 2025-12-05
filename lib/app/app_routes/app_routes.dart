import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/3d_order/presentation/3d_order_page.dart';
import 'package:lovoj/about_us.dart/about_us_list_page.dart';
import 'package:lovoj/about_us.dart/about_us_page.dart';
import 'package:lovoj/accessaries_module/presentation/accesseries_home.dart';
import 'package:lovoj/accessories_settings/mockData/callback_class.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/accessories_settings/presentation/accessories_details_page.dart';
import 'package:lovoj/accessories_settings/presentation/accessories_setting_page.dart';
import 'package:lovoj/accessories_settings/presentation/add_accessories_form_page.dart';
import 'package:lovoj/accounts/accounts_page.dart';
import 'package:lovoj/address/presentation/add_address.dart';
import 'package:lovoj/address/presentation/address_list.dart';
import 'package:lovoj/analytics/my_firebase_analytics.dart';
import 'package:lovoj/app/app_routes/route_observer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/appointment/add_appointment.dart';
import 'package:lovoj/appointment/appointment_page.dart';
import 'package:lovoj/auth/presentation/login/presentation/login_page.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/profile_onboarding_wizard_page.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/speciality_wizard/are_you_page.dart';
import 'package:lovoj/auth/presentation/otp/presentation/otp_page.dart';
import 'package:lovoj/auth/presentation/sign_up/presentation/sign_up_page.dart';
import 'package:lovoj/catalog/add_new_catalog.dart';
import 'package:lovoj/catalog/cataloag_type_page.dart';
import 'package:lovoj/catalog/catalog_view_page.dart';
import 'package:lovoj/category_selection/presentation/category_selection_page.dart';
import 'package:lovoj/coupons_and_tax/presentation/add_new_coupons.dart';
import 'package:lovoj/coupons_and_tax/presentation/add_new_tax.dart';
import 'package:lovoj/coupons_and_tax/presentation/coupons_and_tax.dart';
import 'package:lovoj/coupons_and_tax/presentation/coupons_tab_page.dart';
import 'package:lovoj/coupons_and_tax/presentation/tax_tab_page.dart';
import 'package:lovoj/currency/currency_page.dart';
import 'package:lovoj/customer/model/get_all_measurement_model.dart';
import 'package:lovoj/customer/presentation/add_customer_page.dart';
import 'package:lovoj/customer/presentation/customer_add_new_measurment.dart';
import 'package:lovoj/customer/presentation/customer_list_page.dart';
import 'package:lovoj/customer/presentation/customer_measurement_custom_page.dart';
import 'package:lovoj/customer/presentation/customer_measurement_data_list.dart';
import 'package:lovoj/customer/presentation/customer_measurement_ready_made_page.dart';
import 'package:lovoj/customer/presentation/customer_order_history.dart';
import 'package:lovoj/customer/presentation/edit_customer_page.dart';
import 'package:lovoj/cutter/mock_data/cutter_mock_data.dart';
import 'package:lovoj/cutter/presentation/cutter_completed_page.dart';
import 'package:lovoj/cutter/presentation/cutter_home_page.dart';
import 'package:lovoj/cutter/presentation/cutter_ongoing_page.dart';
import 'package:lovoj/cutter/widget/scaner.dart';
import 'package:lovoj/dashbord/presentation/dashboard_page.dart';
import 'package:lovoj/expenses/presentation/expenses.dart';
import 'package:lovoj/fabric/presentation/add_fabric/add_fabric_page.dart';
import 'package:lovoj/fabric/presentation/fabric_load_or_add.dart';
import 'package:lovoj/fabric/presentation/fabric_setting.dart';
import 'package:lovoj/fabric/presentation/show_fabric_details.dart';
import 'package:lovoj/fabric_home/presentation/fabric_home.dart';
import 'package:lovoj/fabric_module/view/dashboard/persentaion/fabric_dashboard.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_bill_invoice/fabric_quick_order_bill_invoice_page.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_customer/fabric_quick_order_customer_page.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_page.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_product/fabric_quick_order_product_page.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_special_instruction/fabric_add_special_instruction_page.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_special_instruction/fabric_quick_order_special_instruction_page.dart';
import 'package:lovoj/factory/presentation/factory_home.dart';
import 'package:lovoj/find_fabric/presentation/associate_page.dart';
import 'package:lovoj/help_and_support/presentation/chat_page.dart';
import 'package:lovoj/help_and_support/presentation/help_page.dart';
import 'package:lovoj/help_and_support/presentation/support_page.dart';
import 'package:lovoj/hidden_drawer/hidden_drawer.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/language/language_page.dart';
import 'package:lovoj/lovoj_setup/presentation/lovoj_setup_page.dart';
import 'package:lovoj/master_tailor/mock_data/master_tailor_mock_data.dart';
import 'package:lovoj/master_tailor/presentation/master_ongoing_page.dart';
import 'package:lovoj/master_tailor/presentation/master_tailor_completed_page.dart';
import 'package:lovoj/master_tailor/presentation/master_tailor_page.dart';
import 'package:lovoj/master_tailor/presentation/qc_fail/qc_fail_home.dart';
import 'package:lovoj/master_tailor/widget/cut_pattens_edit_page.dart';
import 'package:lovoj/master_tailor/presentation/master_tailor_main_home_page.dart';
import 'package:lovoj/my_order_screens/presentation/my_order_details_page.dart';
import 'package:lovoj/my_order_screens/presentation/my_order_page.dart';
import 'package:lovoj/notification/presentation/notification_page.dart';
import 'package:lovoj/on_bording/presentation/on_bording_page.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:lovoj/payment_setup/presentation/bank_account_page.dart';
import 'package:lovoj/payment_setup/presentation/iban_number_page.dart';
import 'package:lovoj/payment_setup/presentation/payment_setup_page.dart';
import 'package:lovoj/payment_setup/presentation/paymeny_qr_code_page.dart';
import 'package:lovoj/payment_setup/presentation/paypal_page.dart';
import 'package:lovoj/payment_setup/presentation/upi_id_page.dart';
import 'package:lovoj/permissions/persentation/permission_page.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/preseantation/account_status_page.dart';
import 'package:lovoj/profile/preseantation/business_profile.dart';
import 'package:lovoj/profile/preseantation/edit_profile_page.dart';
import 'package:lovoj/profile/preseantation/my_profile_page.dart';
import 'package:lovoj/profile/preseantation/personal_profile_page.dart';
import 'package:lovoj/profile/preseantation/signature_page.dart';
import 'package:lovoj/profile/preseantation/store_information/store_information_page.dart';
import 'package:lovoj/profile/preseantation/update_password_profile.dart';
import 'package:lovoj/quality_control/presentation/quality_control_completedpage.dart';
import 'package:lovoj/quality_control/presentation/quality_control_homepage.dart';
import 'package:lovoj/quality_control/presentation/quality_controll_ongoingpage.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/presentation/3d_product_view/3d_product_view.dart';
import 'package:lovoj/quick_order/presentation/quick_order_alteration/quick_order_alteration_page.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/payment_method/payment_method_page.dart';
import 'package:lovoj/quick_order/presentation/quick_order_contrast/contrast_item_details.dart';
import 'package:lovoj/quick_order/presentation/quick_order_contrast/quick_order_contast.dart';
import 'package:lovoj/quick_order/presentation/quick_order_customer/quick_order_customer.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurement_instruction/quick_order_measurement_instruction.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/ai_image/quick_measurements_aiImage.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/ai_simulation/aiSimulation_check_measurement.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/ai_simulation/quick_measurement_ai_simulation_bmi.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/ai_simulation/quick_measurements_ai_simulation.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/custom/quick_measurements_customer.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_measurement_main.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_order_measurement_page.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/readymade/quick_measurements_readyMade.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/voice_note/quick_measurement_voice_note_page.dart';
import 'package:lovoj/quick_order/presentation/quick_order_page.dart';
import 'package:lovoj/quick_order/presentation/quick_order_product/quick_product.dart';
import 'package:lovoj/quick_order/presentation/readymade_and_accessories/assessories/quick_order_assessories_product.dart';
import 'package:lovoj/quick_order/presentation/readymade_and_accessories/quick_order_ready_made_and_accessories.dart';
import 'package:lovoj/quick_order/presentation/readymade_and_accessories/readymade/quick_order_readymade_product.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_main_page.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';
import 'package:lovoj/quick_order/widget/date_picker_page.dart';
import 'package:lovoj/quick_order/widget/payment_method.dart/account_details.dart';
import 'package:lovoj/quick_order/widget/payment_method.dart/iban_number.dart';
import 'package:lovoj/quick_order/widget/payment_method.dart/pay_pal.dart';
import 'package:lovoj/quick_order/widget/payment_method.dart/payment_qr_code.dart';
import 'package:lovoj/quick_order/widget/payment_method.dart/upi_id.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/connect_factory_page.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/edit_factory_details_oldpage.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/factory_details_Page.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/factory_otp_page.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/own_factory_setup_page.dart';
import 'package:lovoj/quick_order_setup/factory/presentation/see_details_page.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';
import 'package:lovoj/quick_order_setup/presentation/button_setup/add_button_setup_page.dart';
import 'package:lovoj/quick_order_setup/presentation/button_setup/button_hole_setup_list_page.dart';
import 'package:lovoj/quick_order_setup/presentation/button_setup/button_setup_list_page.dart';
import 'package:lovoj/quick_order_setup/presentation/button_setup/button_thread_list.dart';
import 'package:lovoj/quick_order_setup/presentation/font_setup/font_setup_list_page.dart';
import 'package:lovoj/quick_order_setup/presentation/font_setup/quick_order_font_setup.dart';
import 'package:lovoj/quick_order_setup/presentation/font_setup/thread_color_list_page.dart';
import 'package:lovoj/quick_order_setup/presentation/measurment_setup/add_measurments.dart';
import 'package:lovoj/quick_order_setup/presentation/measurment_setup/measurment_category_select.dart';
import 'package:lovoj/quick_order_setup/presentation/order_setup/generate_order_number.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/library/quick_order_setup_library_add.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/library/quick_order_setup_product_library.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/own_product/quick_order_setup_own_product.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/own_product/quick_order_setup_product_add.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/quick_order_setup_select_type.dart';
import 'package:lovoj/quick_order_setup/presentation/quick_order_setup_page.dart';
import 'package:lovoj/ready_made/mock_data/readymade_callback_class.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/ready_made/presentation/add_ready_made_form_page.dart';
import 'package:lovoj/ready_made/presentation/ready_made_setting_page.dart';
import 'package:lovoj/ready_made/presentation/redy_made_details_page.dart';
import 'package:lovoj/reports/report_customer_page.dart';
import 'package:lovoj/reports/report_sales_customer.dart';
import 'package:lovoj/reports/reports_page.dart';
import 'package:lovoj/reports/sales_invoice_page.dart';
import 'package:lovoj/sales_module/presentation/sales_my_order_page.dart';
import 'package:lovoj/sales_module/presentation/sales_page.dart';
import 'package:lovoj/sattelment/settlement_page.dart';
import 'package:lovoj/setting/setting_page.dart';
import 'package:lovoj/shop_product/presentation/shop_product.dart';
import 'package:lovoj/shopping_cart/save_for_later_page.dart';
import 'package:lovoj/shopping_cart/shopping_cart_address.dart';
import 'package:lovoj/shopping_cart/shopping_cart_page.dart';
import 'package:lovoj/splash/presentation/splash_page.dart';
import 'package:lovoj/stitiching/presentation/stitching_completed_page.dart';
import 'package:lovoj/stitiching/presentation/stitching_main_home_page.dart';
import 'package:lovoj/stitiching/presentation/stitching_ongoing_page.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/persentation/measurement_order_views/measurement_contrast_list.dart';
import 'package:lovoj/stylist/persentation/measurement_order_views/stylist_measure_order_customer.dart';
import 'package:lovoj/stylist/persentation/measurement_order_views/stylist_measure_order_product.dart';
import 'package:lovoj/stylist/persentation/measurement_order_views/stylist_measurement_appointment_order.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_measurement_readymade_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_measurement_voice_note_page.dart';
import 'package:lovoj/stylist/persentation/old_screens/stylist_permission_setup.dart';
import 'package:lovoj/stylist/persentation/old_screens/stylist_questionneir_page.dart';
import 'package:lovoj/stylist/persentation/stylist_home_page.dart';
import 'package:lovoj/stylist/persentation/stylist_location_map_page.dart';
import 'package:lovoj/stylist/persentation/stylist_login_screens/stylist_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/contrast_details_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/measurement_custom_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/measurement_options_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_bill_invoice_page.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_measurement_special_intruction.dart';
import 'package:lovoj/visit_store/store/presentation/visit_store_screen.dart';
import 'package:lovoj/worker/add_worker/presentation/app_worker.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/presentation/edit_user_page.dart';
import 'package:lovoj/worker/presentation/worker_list_page.dart';
import 'package:lovoj/worker/task_actions/presentation/worker_home_page.dart';

import '../../stylist/persentation/measurement_order_views/alteration_order_alteration.dart';

class AppRoutes {
  static GoRouter router = GoRouter(
    initialLocation: '/',
    navigatorKey: sl<NavigationService>().navigatorKey,
    observers: [FirebaseAnalyticsServices.firebaseAnalyticsObserver, AppNavigatorObserver()],
    debugLogDiagnostics: true,
    restorationScopeId: AppConstData.APP_RESTORE_STATE_ID,
    routes: [
      GoRoute(
        path: '${AppRouteName.flipCardRouteName}/:storeName',
        builder: (context, state) => FlipCardPage(storeName: state.pathParameters['storeName']!),
      ),
      GoRoute(
        path: AppRouteName.otpRouteName,
        builder: (context, state) => OtpPage(
          userEmail: state.uri.queryParameters['userEmail'],
          fullName: state.uri.queryParameters['fullName'],
          number: state.uri.queryParameters['number'],
          password: state.uri.queryParameters['password'],
          storeType: state.uri.queryParameters['storeType'],
          countryCode: state.uri.queryParameters['countryCode'],
          stylishLocation: state.uri.queryParameters['stylishLocation'],
          stylishFulladdress: state.uri.queryParameters['stylishFulladdress'],
          stylistType: state.uri.queryParameters['stylistType'],
          loginType: state.uri.queryParameters['type'] ?? 'password',
          role: state.uri.queryParameters['role'],
        ),
      ),
      // category selection route
      GoRoute(
        path: AppRouteName.categorySectionRouteName,
        builder: (context, state) {
          log('login');

          // return CategorySelectPage();
          return CategorySelectionPage();
        },
      ),

      GoRoute(
        path: AppRouteName.loginRouteName,
        builder: (context, state) {
          final storeType = state.pathParameters['storeType'] ?? state.uri.queryParameters['storeType'] ?? 'admin';
          return FlipCardPage(
            storeName: storeType,
          );
        },
      ),
      GoRoute(
        path: AppRouteName.defaultRoute,
        builder: (context, state) => SplashPage(),
        // builder: (context, state) => FlutterNativeView(),
      ),
      GoRoute(
        path: '${AppRouteName.homeRouteName}/:storeName',
        builder: (context, state) => HiddenDrawer(
          storeType: state.pathParameters['storeName']!,
        ),
      ),
      GoRoute(
        path: '${AppRouteName.signUpRouteName}/:storeType',
        builder: (context, state) => SignUpPage(
          storeType: state.pathParameters['storeType'],
          onTap: () {},
        ),
      ),
      GoRoute(
        path: AppRouteName.onBording,
        builder: (context, state) => OnBoardingPage(),
      ),
      GoRoute(
        path: AppRouteName.associateRouteName,
        builder: (context, state) => AssociatePage(),
      ),
      GoRoute(
        path: AppRouteName.myOrderMainRouteName,
        builder: (context, state) => MyOrderScreenNew(
          isDelete: false,
        ),
      ),
      GoRoute(
        path: AppRouteName.myProfileRouteName,
        builder: (context, state) => MyProfilePage(),
      ),
      GoRoute(
        path: AppRouteName.editProfileRouteName,
        builder: (context, state) {
          return EditProfilePage(
            phoneNumber: state.uri.queryParameters['phone']!,
            image: state.uri.queryParameters['image']!,
            profileData: state.extra as ProfileModel?,
          );
        },
      ),
      GoRoute(
        path: AppRouteName.personalProfileRouteName,
        builder: (context, state) {
          List data = state.extra as List;
          return PersonalProfilePage(
            personalProfileDatum: data.first as PersonalProfileDatum?,
            profileImageData: data.last as ProfileImageData?,
          );
        },
      ),
      GoRoute(
        path: AppRouteName.businessProfileRouteName,
        builder: (context, state) => BusinessProfilePage(
          businessProfileDatum: state.extra as BusinessProfileDatum?,
        ),
      ),
      // store information rote
      GoRoute(
        path: AppRouteName.storeInformationPage,
        builder: (context, state) => StoreInformationPage(),
      ),
      GoRoute(
        path: AppRouteName.dashboardRouteName,
        builder: (context, state) => DashboardPage(),
      ),
      GoRoute(
        path: AppRouteName.myProfileUpdatePassworfRouteName,
        builder: (context, state) => UpdatePasswordProfilePage(),
      ),

      GoRoute(
        path: AppRouteName.settingRouteName,
        builder: (context, state) => SettingPage(),
      ),
      // GoRoute(
      //   path: AppRouteName.factoryProfileRouteName,
      //   builder: (context, state) => FactoryInformationPage(),
      // ),

      GoRoute(
        path: AppRouteName.quickOrderRouteName,
        builder: (context, state) => QuickOrderPage(),
      ),
      GoRoute(
        path: "${AppRouteName.quickOrderCustomerRouteName}",
        builder: (context, state) => QuickOrderCustomerPage(),
      ),

      GoRoute(
        path: AppRouteName.shoppingCartRouteName,
        builder: (context, state) => ShoppingCartPage(),
      ),
      GoRoute(
        path: AppRouteName.settlementPageRouteName,
        builder: (context, state) => SettlementPage(),
      ),

      GoRoute(
        path: AppRouteName.measurementsRouteName,
        builder: (context, state) => QuickMeasurementsCustomer(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),

      GoRoute(
        path: AppRouteName.qcmMeasurementInstructions,
        builder: (context, state) => QuickOrderMeasurementAndInstruction(),
      ),

      GoRoute(
        path: AppRouteName.quickorderContrastePage,
        builder: (context, state) => QuickOrderContrastPage(),
      ),

      GoRoute(
        path: AppRouteName.quickOrderContrastDetail,
        builder: (context, state) => ContrastItemDetailsPage(
          index: state.uri.queryParameters['index'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRouteName.addUserRouteName,
        builder: (context, state) => AddWorkerPage(),
      ),
      GoRoute(
        path: AppRouteName.listedUserRouteName,
        builder: (context, state) => ListedWorkerPage(),
      ),
      GoRoute(
          path: AppRouteName.visitStoreRouteName,
          builder: (context, state) {
            debugPrint("Visit Store Page Building ${state.uri.queryParameters['id']}");
            return VisitStoreScreen(
              storeId: state.uri.queryParameters['id'] ?? 'B112',
            );
          }),

      GoRoute(
        path: AppRouteName.quickProductRouteName,
        builder: (context, state) => QuickProduct(),
      ),

      GoRoute(
          path: AppRouteName.shopProductRoute,
          builder: (context, state) {
            return ShopProductsPage(
              dashNumber: state.uri.queryParameters['dashNumber'] ?? '',
              storeNumber: state.uri.queryParameters['storeNumber'] ?? '',
              fabricId: state.uri.queryParameters['id'] ?? '',
            );
          }),

      GoRoute(
        path: AppRouteName.quickOrderMeasurmentsPage,
        builder: (context, state) => QuickOrderMeasurmentsPage(),
      ),

      GoRoute(
        path: AppRouteName.quickMeasurmentsMainPageRouteName,
        builder: (context, state) => QuickMeasurementMainPage(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
        ),
      ),
      GoRoute(
        path: AppRouteName.quickMeasurementAiImagePageRouteName,
        builder: (context, state) => QuickMeasurementAiImagePage(),
      ),

      GoRoute(
        path: "${AppRouteName.quickMeasurementAiSimulationPageRouteName}/:gender",
        builder: (context, state) => QuickMeasurementAiSimulationPage(gender: state.pathParameters['gender']!),
      ),
      GoRoute(
        path: "${AppRouteName.aiSimulationPage}/:gender",
        builder: (context, state) => AiSimulationCheckMeasurementPage(gender: state.pathParameters['gender']!),
      ),
      GoRoute(
        path: "${AppRouteName.quickMeasurementAiSimulationBMI}/:gender",
        builder: (context, state) => QuickMeasurementAiSimulationBMIPage(gender: state.pathParameters['gender']!),
      ),
      GoRoute(
        path: AppRouteName.quickMeasurementReadyMadePageRouteName,
        builder: (context, state) => QuickMeasurementsReadyMadePage(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),
      GoRoute(
        path: AppRouteName.quickOrderReadyMadeProductAccessoriesMainPage,
        builder: (context, state) => QuickOrderAccessoriesProductMain(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderReadyMadeProductAccessoriesProductPage,
        builder: (context, state) => QuickOrderReadyMadeProduct(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderReadyMadeProductAccessoriesAssessorsPage,
        builder: (context, state) => ReadymadeAccessoriesSetup3(),
      ),
      GoRoute(
        path: AppRouteName.measurementVoiceNotePage,
        builder: (context, state) => MeasurementVoiceNotePage(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),

      GoRoute(
        path: AppRouteName.billInvoicePage,
        builder: (context, state) => BillInvoicePage(
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),
      GoRoute(
        path: AppRouteName.payPalWidget,
        builder: (context, state) => PayPalWidget(
          payPalId: state.extra as List<Paypal>,
        ),
      ),
      GoRoute(
        path: AppRouteName.ibanNumberWidget,
        builder: (context, state) => IbanNumberWidget(
          ibans: state.extra as List<Iban>,
        ),
      ),
      GoRoute(
        path: AppRouteName.banckAccountWiget,
        builder: (context, state) => BanckAccountWiget(
          account: state.extra as List<Account>,
        ),
      ),

      GoRoute(
        path: AppRouteName.upiIdWidget,
        builder: (context, state) => UpiIdWidget(
          upi: state.extra as List<Upi>,
        ),
      ),
      GoRoute(
        path: AppRouteName.paymentQrCodeWidget,
        builder: (context, state) => PaymentQrCodeWidget(
          qrCode: state.extra as List<QrCode>,
        ),
      ),

      GoRoute(
        path: AppRouteName.calenderPageRouteName,
        builder: (context, state) => DatePickerPage(),
      ),

      GoRoute(
        path: AppRouteName.appointmentPageRouteName,
        builder: (context, state) => AppointmentPage(),
      ),
      GoRoute(
        path: AppRouteName.addAppointmentPageRouteName,
        builder: (context, state) => AddAppointment(
          onDateSelected: (String value) {},
        ),
      ),

      GoRoute(
        path: AppRouteName.addNewCouponsPageRouteName,
        builder: (context, state) => AddNewCoupons(),
      ),

      GoRoute(
        path: AppRouteName.addNewTaxPageRouteName,
        builder: (context, state) => AddNewTax(
          type: state.uri.queryParameters['type'] ?? "gst",
        ),
      ),
      GoRoute(
        path: AppRouteName.animatedButtonBarPageRouteName,
        builder: (context, state) => AnimatedButtonBar(),
      ),
      GoRoute(
        path: AppRouteName.couponsTabPageRouteName,
        builder: (context, state) => CouponsTab(),
      ),
      GoRoute(
        path: AppRouteName.taxTabPageRouteName,
        builder: (context, state) => TaxTab(),
      ),
      GoRoute(
        path: AppRouteName.addFabricPageRouteName,
        builder: (context, state) => AddFabricPage(
          id: state.uri.queryParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRouteName.loadFabricPage,
        builder: (context, state) => FabricLoadORAdd(),
      ),

      GoRoute(
        path: AppRouteName.factoryHomeRouteName,
        builder: (context, state) {
          return FactoryHomePage();
        },
      ),

      // Quality Control Module Route

      GoRoute(
        path: AppRouteName.qualityControlPage,
        builder: (context, state) {
          return QualityControlPage();
        },
      ),
      GoRoute(
        path: AppRouteName.qualityControlOngoingPage,
        builder: (context, state) {
          return QCOnGoingPage();
        },
      ),
      GoRoute(
        path: AppRouteName.qualityControlCompletedPage,
        builder: (context, state) {
          return QcCompletedPage();
        },
      ),

      GoRoute(
        path: AppRouteName.qualityControlfailPage,
        builder: (context, state) {
          return QualityControlFailPage();
        },
      ),

      ///////// Fabric \\\\\\\\\\\\\\\
      GoRoute(
        path: AppRouteName.fabricHomeRouteName,
        builder: (context, state) {
          return FabricHomePage();
        },
      ),
      ///////// Accessories \\\\\\\\\\\\\\\
      GoRoute(
        path: AppRouteName.accessoriesHomeRouteName,
        builder: (context, state) {
          return AccessoriesHomePage();
        },
      ),

      GoRoute(
        path: AppRouteName.currencyPageRouteName,
        builder: (context, state) => CurrencyPage(),
      ),
      GoRoute(
        path: AppRouteName.languagePageRouteName,
        builder: (context, state) => LanguagePage(),
      ),
      GoRoute(
        path: AppRouteName.deleteOrderPageRouteName,
        builder: (context, state) => MyOrderScreenNew(
          isDelete: true,
        ),
      ),

      GoRoute(
        path: AppRouteName.accountPageRouteName,
        builder: (context, state) => AccountPage(),
      ),
      GoRoute(
        path: AppRouteName.reportsPageRouteName,
        builder: (context, state) => ReportsPage(),
      ),
      GoRoute(
        path: AppRouteName.reportCustomerRouteName,
        builder: (context, state) => ReportCustomerPage(),
      ),

      GoRoute(
        path: AppRouteName.reportSealesByCustomerPageRouteName,
        builder: (context, state) => ReportSalesCustomer(
          onDateSelected: (selectedDate) {
            print(selectedDate);
          },
        ),
      ),

      // GoRoute(
      //   path: AppRouteName.uploadVedio,
      //   builder: (context, state) => UploadShortPage(),
      // ),
      GoRoute(
        path: AppRouteName.salesInvoicePageRouteName,
        builder: (context, state) => SalesInvoicePage(),
      ),
      GoRoute(
        path: AppRouteName.showFabricDetailsPageRouteName,
        builder: (context, state) => ShowFabricDetailsPage(
          dashNumber: state.uri.queryParameters['dashNumber'] ?? '',
          storeNumber: state.uri.queryParameters['storeNumber'] ?? '',
          onDelete: (state.extra ?? () {}) as VoidCallback,
        ),
      ),
      GoRoute(
        path: AppRouteName.fabricSettingPageRouteName,
        builder: (context, state) => FabricSettingPage(),
      ),
      GoRoute(
        path: AppRouteName.editUserPageRouteName,
        builder: (context, state) => EditUserPage(
          worker: state.extra as Workers,
        ),
      ),
      GoRoute(
        path: AppRouteName.quickOrderSetupPage,
        builder: (context, state) => QuickOrderSetupPage(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderSetupSelectProduct,
        builder: (context, state) => QuickOrderSetupSelectProductPage(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderAddOwnProduct,
        builder: (context, state) => QuickOrderAddOwnProductPage(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderAddLibraryProductCat,
        builder: (context, state) => ProductLibraryCategoryPage(),
      ),
      GoRoute(
        path: AppRouteName.quickOrderSetupAdd,
        builder: (context, state) => QuickOrderSetupAdd(
          isEdit: state.uri.queryParameters['isEdit'] == "true" ? true : false,
          data: state.extra != null ? state.extra as QuickOrderSetupProductRequest : null,
        ),
      ),
      GoRoute(
        path: "${AppRouteName.quickOrderSetupLibraryProductAdd}/:gender/:category",
        builder: (context, state) => QuickOrderSetupLibraryProductAdd(
          category: state.pathParameters['category'] ?? '',
          gender: state.pathParameters['gender'] ?? '',
        ),
      ),

      ///Customer pages
      GoRoute(
        path: AppRouteName.customerListpage,
        builder: (context, state) => CustomerListPage(),
      ),
      GoRoute(
        path: AppRouteName.customerAddpage,
        builder: (context, state) => CustomerAddPage(
          isEdit: state.uri.queryParameters['isEdit'] ?? "false",
          number: state.uri.queryParameters['number'] ?? "",
        ),
      ),
      GoRoute(
        path: "${AppRouteName.customerEditpage}/:number/:gender/:customerId",
        builder: (context, state) => EditCustomerPage(
            customerNumber: state.pathParameters['number']!,
            gender: state.pathParameters['gender']!,
            customerId: state.pathParameters['customerId']!),
      ),
      GoRoute(
        path: AppRouteName.customerListpage,
        builder: (context, state) => CustomerListPage(),
      ),
      GoRoute(
        path: "${AppRouteName.customeMeasurementListpage}/:gender/:customerId",
        builder: (context, state) => CustomerMeasurementListPage(
            productName: state.uri.queryParameters['productName'] ?? '',
            gender: state.pathParameters['gender']!,
            customerId: state.pathParameters['customerId']!),
      ),
      GoRoute(
        path: "${AppRouteName.orderHistoryCustomer}/:customerId",
        builder: (context, state) => CustomerOrderHistory(
          customerId: state.pathParameters['customerId'] ?? '',
        ),
      ),

      GoRoute(
        path: "${AppRouteName.customerMeasurementCustompage}/:gender/:customerId",
        builder: (context, state) => CustomerMeasurementCustomPage(
            gender: state.pathParameters['gender']!, customerId: state.pathParameters['customerId']!),
      ),
      GoRoute(
        path: "${AppRouteName.customerAddMeasurement}/:gender/:customerId",
        builder: (context, state) => CustomerAddCmeasurment(
          gender: state.pathParameters['gender'] ?? '',
          customerId: state.pathParameters['customerId'] ?? '',
          measuremnts: (state.extra ?? CustomerMeasurementProduct()) as CustomerMeasurementProduct,
        ),
      ),
      GoRoute(
        path: AppRouteName.customerMeasurementReadyMadepage,
        builder: (context, state) => CustomerMeasurementReadyMadePage(),
      ),

      ///Shopping Pages
      GoRoute(
        path: AppRouteName.shoppingAddress,
        builder: (context, state) => ShoppingAddress(),
      ),
      GoRoute(
        path: AppRouteName.saveForLaterPage,
        builder: (context, state) => SaveForLaterPage(),
      ),

      // Measurment
      GoRoute(
        path: "${AppRouteName.quickOrderSetupaddMeasurements}/:gender/:category",
        builder: (context, state) => AddMeasurements(
          gender: state.pathParameters['gender'] ?? '',
          category: state.pathParameters['category'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRouteName.quickOrderSetupMeasurementCategory,
        builder: (context, state) => MeasurmentCategoryPage(),
      ),

      // Adresss
      GoRoute(
        path: AppRouteName.addAddress,
        builder: (context, state) => AddAddressPage(
          isEdit: state.uri.queryParameters['isEdit'] ?? 'false',
        ),
      ),
      GoRoute(
        path: AppRouteName.addressList,
        builder: (context, state) => AddressList(),
      ),

      // Cutter
      GoRoute(
        path: AppRouteName.cutterHomePage,
        builder: (context, state) => CutterHomePage(optionList: cutterFilterItem),
      ),
      GoRoute(
        path: AppRouteName.cutterOngpingPage,
        builder: (context, state) => CutterOnGoingPage(),
      ),
      GoRoute(
        path: AppRouteName.cutterCompletedPage,
        builder: (context, state) => CutterCompletedPage(),
      ),
      //Quick Order Button Setup

      GoRoute(
        path: AppRouteName.addButtonSetupPage,
        builder: (context, state) => AddButtonSetupPage(),
      ),
      GoRoute(
        path: "${AppRouteName.buttonSetupListPage}/:category",
        builder: (context, state) => ButtonSetupListPage(
          category: state.pathParameters['category'] ?? '̦',
        ),
      ),
      GoRoute(
        path: "${AppRouteName.buttonHoleSetupListPage}/:category",
        builder: (context, state) => ButtonHoleSetupListPage(
          category: state.pathParameters['category'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRouteName.fontSetupPage,
        builder: (context, state) => FontSetupPage(),
      ),
      GoRoute(
        path: AppRouteName.fontSetupListPage,
        builder: (context, state) => FontSetupListPage(),
      ),
      GoRoute(
        path: AppRouteName.embroideryThreadColoprListPage,
        builder: (context, state) => EmbroideryThreadColoprListPage(),
      ),
      GoRoute(
        path: AppRouteName.specialInstrictionPage,
        builder: (context, state) => SpecialInstrictionPage(
          index: state.uri.queryParameters['index'] ?? '',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),

      GoRoute(
        path: AppRouteName.specialInstrictionMainPage,
        builder: (context, state) => SpecialInstrictionMainPage(),
      ),

      GoRoute(
        path: AppRouteName.buttonColorSetupListPage,
        builder: (context, state) => ButtonThreadColorPage(),
      ),

      GoRoute(
        path: AppRouteName.setOrderNumber,
        builder: (context, state) => GenerateOrderNumber(),
      ),

      // QR Code
      GoRoute(
        path: AppRouteName.qRCodePage,
        builder: (context, state) => QRCodePage(),
      ),
//Setting ReadyMade

      GoRoute(
        path: AppRouteName.readyMadeFormPage,
        builder: (context, state) => ReadyMadeFormPage(
          details: state.extra as ReadymadeProduct?,
        ),
      ),
      GoRoute(
        path: AppRouteName.readyMadeSettingPage,
        builder: (context, state) => ReadyMadeSettingPage(),
      ),
      GoRoute(
        path: AppRouteName.readyMadeDetailsPage,
        builder: (context, state) => ReadyMadeDetailsPage(
          callBack: state.extra as ReadymadeSetupCallBack,
          // readyMadeDetails: state.extra! as ReadymadeProduct,
        ),
      ),
//Setting Accessories
      GoRoute(
        path: AppRouteName.addAccessoriesFormPage,
        builder: (context, state) => AddAccessoriesFormPage(
          details: state.extra as FoundAccessory?,
        ),
      ),
      GoRoute(
        path: AppRouteName.accessoriesSettingPage,
        builder: (context, state) => AccessoriesSettingPage(),
      ),
      GoRoute(
        path: AppRouteName.acessoriesDetailsPage,
        builder: (context, state) => AcessoriesDetailsPage(
          callBack: state.extra as AccessoriesSetupCallBack,
        ),
      ),

      // Master Tailor Rotes

      GoRoute(
        path: AppRouteName.masterTailorPage,
        builder: (context, state) => MasterTailorPage(),
      ),
      GoRoute(
        path: AppRouteName.masterTailorOngoingPage,
        builder: (context, state) => MasterTailorOnGoingPage(),
      ),
      GoRoute(
        path: AppRouteName.masterTailorCompletePage,
        builder: (context, state) => MasterTailorCompletedPage(),
      ),
      GoRoute(
        path: AppRouteName.cutPatternsEditPage,
        builder: (context, state) => CutPatternsEditPage(
          item: state.extra! as CutPatternsList,
        ),
      ),

      GoRoute(
        path: AppRouteName.masterTailorMainHomePage,
        builder: (context, state) => MasterTailorMainHomePage(),
      ),

      // Sales Rotes

      GoRoute(
        path: AppRouteName.salesPage,
        builder: (context, state) => SalesHomePage(),
      ),

      GoRoute(
        path: AppRouteName.salesMyOrderPage,
        builder: (context, state) => SalesMyOrderPage(
          onDateSelected: (selectedDate) {
            print(selectedDate);
          },
          curStep: 6,
          stepCompleteColor: Color(0xff009F10),
          totalSteps: 6,
        ),
      ),
// Fabric Module Routes

      GoRoute(
        path: AppRouteName.fabricQuickOrderPage,
        builder: (context, state) => FabricQuickOrderPage(),
      ),

      GoRoute(
        path: AppRouteName.fabricQuickOrderCustomerPage,
        builder: (context, state) => FabricQuickOrderCustomerPage(),
      ),
      GoRoute(
        path: AppRouteName.fabricQuickOrderProductPage,
        builder: (context, state) => FabricQuickOrderProductPage(),
      ),
      GoRoute(
        path: AppRouteName.fabricQuickOrderSpecialInstructionPage,
        builder: (context, state) => FabricQuickOrderSpecialInstructionPage(),
      ),
      GoRoute(
        path: AppRouteName.fabricQuickOrderAddSpecialInstructionPage,
        builder: (context, state) => FabricAddSpecialInstructionPage(),
      ),
      GoRoute(
        path: AppRouteName.fabricQuickOrderBillInvoicePage,
        builder: (context, state) => FabricQuickOrderBillInvoicePage(),
      ),

      // Factory Setup Routes

      GoRoute(
        path: AppRouteName.factoryDetailsPage,
        builder: (context, state) => FactoryDetailsPage(),
      ),

      GoRoute(
        path: AppRouteName.connectFactoryPage,
        builder: (context, state) => ConnectFactoryPage(),
      ),

      GoRoute(
        path: AppRouteName.editFactoryDetailsPage,
        builder: (context, state) => EditFactoryDetailsPage(),
      ),

      GoRoute(
        path: AppRouteName.ownFactorySetupPage,
        builder: (context, state) => OwnFactorySetupPage(),
      ),
      GoRoute(
        path: AppRouteName.factoryOtpPage,
        builder: (context, state) => FactoryOtpPage(),
      ),

      GoRoute(
        path: AppRouteName.seeDetailsPage,
        builder: (context, state) => SeeDetailsPage(),
      ),
      //Notification
      GoRoute(
        path: AppRouteName.notification,
        builder: (context, state) => NotificationPage(),
      ),

      // Support Routes

      GoRoute(
        path: AppRouteName.supportPage,
        builder: (context, state) => SupportPage(),
      ),
      GoRoute(
        path: AppRouteName.chatPage,
        builder: (context, state) => ChatPage(),
      ),
      // Help Routes
      GoRoute(
        path: AppRouteName.helpPage,
        builder: (context, state) => HelpPage(),
      ),

      // Stitiching Routes

      GoRoute(
        path: AppRouteName.stitchingPage,
        builder: (context, state) => StitchingPage(),
      ),
      GoRoute(
        path: AppRouteName.stitchingOnGoingPage,
        builder: (context, state) => StichingOnGoingPage(),
      ),
      GoRoute(
        path: AppRouteName.stitchingCompletedPage,
        builder: (context, state) => StitchingCompletedPage(),
      ),

      // Payment Setup Routes

      GoRoute(
        path: AppRouteName.paymentSetupPage,
        builder: (context, state) => PaymentSetupPage(),
      ),
      GoRoute(
        path: AppRouteName.payPalPage,
        builder: (context, state) => PayPalPage(
          payPalId: state.extra as List<Paypal>,
        ),
      ),
      GoRoute(
        path: AppRouteName.ibanNumberPage,
        builder: (context, state) => IbanNumberPage(
          ibans: state.extra as List<Iban>,
        ),
      ),
      GoRoute(
        path: AppRouteName.banckAccount,
        builder: (context, state) => BanckAccount(accounts: state.extra as List<Account>),
      ),
      GoRoute(
        path: AppRouteName.upiIdPage,
        builder: (context, state) => UpiIdPage(
          upi: state.extra as List<Upi>,
        ),
      ),
      GoRoute(
        path: AppRouteName.paymentQrCode,
        builder: (context, state) => PaymentQrCode(
          qr: state.extra as List<QrCode>,
        ),
      ),
      GoRoute(
        path: AppRouteName.paymentMethodPage,
        builder: (context, state) => PaymentMethod(),
      ),

      GoRoute(
        path: AppRouteName.aboutUpListPage,
        builder: (context, state) => AboutUsListPage(),
      ),
      GoRoute(
        path: AppRouteName.aboutUsPage,
        builder: (context, state) => AboutUsPage(),
      ),

      GoRoute(
        path: AppRouteName.lovojSetupPage,
        builder: (context, state) => LovojSetupPage(),
      ),

      GoRoute(
        path: AppRouteName.accountStatus,
        builder: (context, state) => AccountStatusPage(),
      ),

      // Stylist Module
      GoRoute(
        path: '${AppRouteName.stylistPage}/:storeType',
        builder: (context, state) => StylistPage(
          storeType: state.pathParameters['storeType'],
        ),
      ),

      GoRoute(
        path: AppRouteName.stylistHomePage,
        builder: (context, state) => StylistHomePage(),
      ),
      GoRoute(
        path: AppRouteName.stylistCustomizeLoctionMapPage,
        builder: (context, state) => StylistLocationMapPage(
          item: (state.extra ?? Appointment()) as Appointment,
          type: state.uri.queryParameters['type'] ?? 'Current',
        ),
      ),
      GoRoute(
        path: AppRouteName.stylistMeasurementAppointmentOrder,
        builder: (context, state) => StylistMeasurementAppointmentOrder(
          apointment: (state.extra ?? Appointment()) as Appointment,
        ),
      ),

      GoRoute(
        path: AppRouteName.stylistCustomizeCustomerPage,
        builder: (context, state) => StylistMeasurementCustomerPage(),
      ),
      GoRoute(
        path: AppRouteName.stylistCustomizeProductPage,
        builder: (context, state) => StylistMeasurementOrderPorduct(),
      ),
      GoRoute(
        path: AppRouteName.stylistCustomizeMeasurementPage,
        builder: (context, state) => StylistMeasurementContrastListPage(
          type: state.uri.queryParameters['type'] ?? 'contrast',
        ),
      ),
      GoRoute(
        path: "${AppRouteName.stylistmeasurmentMainPage}/:index/:type",
        builder: (context, state) => StylistMeasurementMainPage(
          index: state.pathParameters['index'] ?? '0',
          type: state.pathParameters['type'] ?? 'product',
        ),
      ),
      GoRoute(
        path: AppRouteName.stylistMeasurementVoiceNotePage,
        builder: (context, state) => StylistMeasurementVoiceNotePage(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),
      GoRoute(
        path: AppRouteName.stylistMeasurementReadymadePage,
        builder: (context, state) => StylistMeasurementReadymadePage(
          index: state.uri.queryParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
          is3DOrder: state.uri.queryParameters['is3d'] == "true" ? true : false,
        ),
      ),
      GoRoute(
        path: "${AppRouteName.stylistmeasurmentCustom}/:index/:type",
        builder: (context, state) => StylietMeasurementsCustom(
          index: state.pathParameters['index'] ?? '0',
          type: state.pathParameters['type'] ?? 'product',
        ),
      ),
      GoRoute(
        path: "${AppRouteName.stylistproductContrast}/:index",
        builder: (context, state) => StylistContrastDetailsPage(
          index: state.pathParameters['index'] ?? '0',
        ),
      ),
      GoRoute(
        path: "${AppRouteName.stylistproductInstruction}/:index",
        builder: (context, state) => StylistSpecialInstrictionPage(
          index: state.pathParameters['index'] ?? '0',
          type: state.uri.queryParameters['type'] ?? 'product',
        ),
      ),
      GoRoute(
        path: AppRouteName.stylistbilInvoice,
        builder: (context, state) => StylistBillInvoicePage(),
      ),

      GoRoute(
        path: AppRouteName.stylistAlteration,
        builder: (context, state) => StylishAlterationPage(),
      ),

// OnBoarding Screens

      GoRoute(
        path: AppRouteName.areYouPage,
        builder: (context, state) => AreYouPage(),
      ),

      GoRoute(
        path: "${AppRouteName.onboardingWizardPage}",
        builder: (context, state) => OnboardingWizardPage(
          job: state.uri.queryParameters['job'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRouteName.signaturePage,
        builder: (context, state) => Signaturepage(
          signatureData: (state.extra ?? SignatureData()) as SignatureData,
        ),
      ),
      GoRoute(
        path: AppRouteName.stylistpermissionsetup,
        builder: (context, state) => StylishPermissionSetupPage(),
      ),
      GoRoute(
        path: AppRouteName.stylistQuestionneir,
        builder: (context, state) => StylistQuestionneir(),
      ),
      // GoRoute(
      //   path: AppRouteName.videoAddDetails,
      //   builder: (context, state) => VideoAddDetails(
      //     videoMeta: state.extra as ShortVideoDetails,
      //   ),
      // ),
// Catalog Routes
      GoRoute(
        path: AppRouteName.catalogTypePage,
        builder: (context, state) => CatalogTypePage(),
      ),
      GoRoute(
        path: AppRouteName.catalogViewPage,
        builder: (context, state) => CatalogViewPage(),
      ),
      GoRoute(
        path: AppRouteName.addNewCatalogPage,
        builder: (context, state) => AddNewCatalogPage(),
      ),

      // Html Viewer Page
      GoRoute(
        path: AppRouteName.html_viewer,
        builder: (context, state) => HtmlViewerPage(
          htmlType: (state.extra ?? HtmlType.PRIVACY_POLICY) as HtmlType,
        ),
      ),

      // Expenses Routes
      GoRoute(
        path: AppRouteName.expensesPage,
        builder: (context, state) => ExpensesPage(),
      ),

      // Alteration Routes
      GoRoute(
        path: AppRouteName.addAlterationPage,
        builder: (context, state) => AddAlterationPage(),
      ),

      // Permission Route
      GoRoute(
        path: AppRouteName.permissionPage,
        builder: (context, state) => PermissionPage(),
      ),

      // Product 3d View
      GoRoute(
        path: AppRouteName.product3DViewPage,
        builder: (context, state) => ThreeDProductView(
          product: state.extra as OrderProduct,
        ),
      ),

      // 3D Orders
      GoRoute(
        path: "${AppRouteName.ThreeDMeasurementOptions}/:index",
        builder: (context, state) => ThreeDORderMeasurementOptios(
          index: (state.pathParameters['index'] ?? '-1'),
        ),
      ),
      GoRoute(
        path: AppRouteName.fabricDashboardPage,
        builder: (context, state) => FabricDashboardPage(),
      ),
      GoRoute(
        path: "${AppRouteName.workerHomePage}/:role",
        builder: (context, state) => WorkerHomePage(
          role: (state.pathParameters['role'] ?? ''),
        ),
      ),
      GoRoute(
        path: "${AppRouteName.myOrderDetailsPage}/:id",
        builder: (context, state) => MyOrderDetailsPage(
          id: (state.pathParameters['id'] ?? ''),
          type: state.uri.queryParameters['type'] ?? 'b2b',
        ),
      )
    ],
    onException: (context, state, router) {
      debugPrint("Router Exception ${state.error} $state ${router.state}");
    },
    routerNeglect: true,
  );
}
