import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/3dmodel/presentation/webiview_loader.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_contact_picker/contact_picker.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/customer/model/add_user_form_model.dart';
import 'package:lovoj/fabric/repo/add_fabric_repo.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/mock_data/screen_list.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/mock_data.dart';
import 'package:lovoj/quick_order/mock_data/quick_order_customer_fabric_list.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_measurement_main.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/country_picker.dart';
import 'package:lovoj/quick_order/widget/product_list_item_card_widget.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

part '../widget/3d_customer/3d_customer_widget.dart';
part '../widget/3d_measurement_instruction/3d_measurement_options.dart';
part '../widget/3d_measurement_instruction/3d_order_measurement_instruction_page.dart';
part '../widget/3d_product/3d_product_widget.dart';

class ThreeDOrderPOage extends HookWidget {
  const ThreeDOrderPOage({super.key});

  @override
  Widget build(BuildContext context) {
    var currentPage = useState<int>(0);
    final webViewController = useRef<InAppWebViewController?>(null);
    var currentView = useState<String>(ApiUrls.three_d_model_endpoint);

    void onSubmit() {
      if (currentPage.value == 2) {
        context.push("${AppRouteName.billInvoicePage}?is3d=true");
        return;
      }
      currentPage.value++;
    }

    void handleModelViewChange(InAppWebViewController controller, String view) {
      try {
        if (view == "saveContinue") {
          BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderSearchOrderEvent(
            orderNumber: QuickOrderFormState().order.value.orderCustomer!.id!,
            isOrder: false,
          ));
          currentPage.value++;
          return;
        }
        debugPrint("Model View Changed $view");
        webViewController.value = controller;
        currentView.value = view;
      } catch (e) {
        debugPrint("Error updating notifier $e");
      }
    }

    final screens = useMemoized<List<Widget>>(() => [
          ThreeDCustomer(onSubmit: onSubmit),
          ThreeDProductPage(onViewChange: handleModelViewChange),
          ThreeDOrderMeasurementInstruction(onComplete: onSubmit),
        ]);

    useEffect(() {
      Future.microtask(() {
        QuickOrderFormState().clearALl();
      });
      return () {};
    }, []);

    void backModelNavigation() {
      if (webViewController.value == null) {
        currentPage.value--;
        return;
      }

      switch (currentView.value) {
        case "/product/list":
          currentPage.value--;
          return;
        case "/product/details":
          try {
            webViewController.value?.evaluateJavascript(source: 'handleSteps("/product/details")');
          } catch (e) {
            debugPrint("Error Evaluating Javascript $e");
            context.pop();
          }
          return;
        case "/fabric-form":
          try {
            webViewController.value?.evaluateJavascript(source: 'handleSteps("/fabric-form")');
          } catch (e) {
            debugPrint("Error Evaluating Javascript $e");
            context.pop();
          }

          return;

        default:
          currentPage.value--;
          return;
      }
    }

    Future<void> onBackPressHandler() async {
      if (currentPage.value == 0) {
        if (QuickOrderFormState().order.value.orderCustomer?.id != null) {
          bool? isDiscard = await discardOrderAlert(context);
          if (isDiscard == true) {
            context.pop();
          }
        } else {
          context.pop();
        }

        return;
      }
      if (currentPage.value == 1) {
        backModelNavigation();
        return;
      }
      if (currentPage.value > 0) {
        currentPage.value--;
        return;
      }
      currentPage.value++;
      return;
    }

    var getPageTitile = useCallback(() {
      switch (currentPage.value) {
        case 0:
          return "Customer";
        case 1:
          return "Product";
        case 2:
          return "Meas..&Inst..";
        case 3:
          return 'Bill & Invoice';
        default:
          return "404";
      }
    }, [currentPage.value]);

    return Scaffold(
      appBar: ReusableAppBar(
        centerTitle: false,
        title: ReusableText(
          text: "3D Order/${getPageTitile()}",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
        ),
        leading: ReusablebackButton(
          onPress: onBackPressHandler,
        ),
      ),
      body: SafeArea(
        child: screens[currentPage.value],
      ),
    );
  }
}
