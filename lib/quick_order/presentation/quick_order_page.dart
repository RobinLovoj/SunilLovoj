import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/mock_data.dart';
import 'package:lovoj/quick_order/mock_data/quick_order_list.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/DraftQuickModel/local_database.dart';

class QuickOrderPage extends HookWidget {
  QuickOrderPage({Key? key});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      Future.microtask(() {
        QuickOrderFormState().clearALl();
      });
      return () {};
    }, []);

    final tablet = useListenable(isTablet);

    Future<bool> _isInternetReallySlow() async {
      try {
        final result = await InternetAddress.lookup('google.com').timeout(Duration(seconds: 3));
        return result.isEmpty || result[0].rawAddress.isEmpty;
      } catch (_) {
        return true;
      }
    }

    void _showSnackMessage(String message, {bool isError = true}) {
      ReusableSnackbar(
        message: message,
        isDefault: !isError,
        isError: isError,
      ).showSnackMessage();
    }

    void _discardOrder() {
      final order = QuickOrderFormState().order.value;
      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderDiscardEvent(
          showMessage: false,
          customerId: order.orderCustomer?.id ?? '',
        ),
      );
      clearBillForm();
      QuickOrderFormState().clearALl();
      context.read<DrawerCubit>().changepageCubit(0);
    }

    void completeOrder() async {
      final order = QuickOrderFormState().order.value;
      final hasCustomer = order.orderCustomer?.id?.isNotEmpty ?? false;
      final hasProducts = order.orderProduct?.isNotEmpty ?? false;
      final hasAlterations = order.orderAlteration?.isNotEmpty ?? false;

      final connectivityResult = await Connectivity().checkConnectivity();
      final isOnline = connectivityResult != ConnectivityResult.none;
      final isSlowOrOffline = !isOnline || await _isInternetReallySlow();

      if (!hasCustomer) {
        _showSnackMessage("Please Fill Order Details First");
        return;
      }

      if (hasProducts || hasAlterations) {
        if (!showComplete(3)) {
          _showSnackMessage("Please Fill Measurements for All Products");
          return;
        }
      }

      if (order.isBill == false) {
        _showSnackMessage("Please Fill the Bill details first");
        return;
      }

      if (isSlowOrOffline) {
        _showSnackMessage("Internet is unavailable or too slow. Order saved offline.", isError: false);
        context.read<DrawerCubit>().changepageCubit(0);
        return;
      }

      // If we reach here, all conditions are met
      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderStatusMarkEvent(
          customerId: order.orderCustomer!.id ?? '',
          status: true,
          context: context,
        ),
      );
      // Delete all local data for this customer after completing order
      if (order.orderCustomer?.id != null && order.orderCustomer!.id!.isNotEmpty) {
        await LocalDatabase().deleteAllDataByCustomerId(order.orderCustomer!.id!);
      }
    }

    void handleIncompleteOrder() async {
      final order = QuickOrderFormState().order.value;
      final hasCustomer = order.orderCustomer?.id?.isNotEmpty ?? false;
      final hasProducts = order.orderProduct?.isNotEmpty ?? false;
      final hasAlterations = order.orderAlteration?.isNotEmpty ?? false;

      if (!hasCustomer) {
        _showSnackMessage("No Custom Products Added Discarding Order");
        return;
      }

      if (hasAlterations) {
        _showSnackMessage("Order With Alteration Can not be marked Incomplete.");
        return;
      }

      if (!hasProducts) {
        _showSnackMessage("No Custom Products Added Discarding Order");
        _discardOrder();
        return;
      }

      if (order.isMarked == true) {
        _showSnackMessage("Order Saved in Draft for Later");
        QuickOrderFormState().clearALl();
        clearBillForm();
        context.read<DrawerCubit>().changepageCubit(0);
        return;
      }

      if (order.isBill == true) {
        _showSnackMessage("After Bill Details is Saved Only Completing Order is Possible");
        return;
      }

      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderStatusMarkEvent(
          customerId: order.orderCustomer!.id ?? '',
          status: false,
          context: context,
        ),
      );
      if (order.orderCustomer?.id != null && order.orderCustomer!.id!.isNotEmpty) {
        await LocalDatabase().deleteAllDataByCustomerId(order.orderCustomer!.id!);
      }
    }

    return Scaffold(
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 10.w,
              children: [
                Expanded(
                  child: ReusableButton(
                    width: double.maxFinite,
                    hight: tablet.value ? 52.h : 47.h,
                    onPressed: () {
                      handleIncompleteOrder();
                    },
                    text: 'Incomplete',
                    borderRadius: 12.r,
                    isLoading: state is QuickOrderStatusMarkingState && state.isComplete == false,
                    fontSize: tablet.value ? 20.sp : 16.sp,
                    fontWeight: FontWeight.w600,
                    textColor:
                        showComplete(1) && ((QuickOrderFormState().order.value.orderAlteration?.length ?? 0) == 0)
                            ? AppColor.pinkText
                            : AppColor.whiteText,
                    fontFamily: AppFont.poppins,
                    borderSideColor:
                        showComplete(1) && ((QuickOrderFormState().order.value.orderAlteration?.length ?? 0) == 0)
                            ? AppColor.pinkButtonShadowColor
                            : Colors.grey[400],
                    buttonBackgroundColor:
                        showComplete(1) && ((QuickOrderFormState().order.value.orderAlteration?.length ?? 0) == 0)
                            ? AppColor.whiteText
                            : Colors.grey[400],
                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                  ),
                ),
                Expanded(
                  child: ReusableButton(
                    width: double.maxFinite,
                    hight: tablet.value ? 52.h : 47.h,
                    onPressed: () {
                      completeOrder();
                    },
                    text: 'Complete',
                    borderRadius: 12.r,
                    loadingColorRightDot: AppColor.white,
                    loadingColorLeftDot: AppColor.white,
                    fontSize: tablet.value ? 20.sp : 16.sp,
                    isLoading: state is QuickOrderStatusMarkingState && state.isComplete,
                    fontWeight: FontWeight.w600,
                    textColor: AppColor.whiteText,
                    buttonBackgroundColor:
                        QuickOrderFormState().order.value.isBill == true ? AppColor.pinkButton : Colors.grey[400],
                    borderSideColor: QuickOrderFormState().order.value.isBill == true
                        ? AppColor.pinkButtonShadowColor
                        : Colors.grey[400],
                    fontFamily: AppFont.poppins,
                  ),
                ),
              ],
            );
          },
        ),
      ],
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {},
        builder: (context, state) {
          return ValueListenableBuilder(
            valueListenable: QuickOrderFormState().order,
            builder: (context, value, child) => Container(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
                vertical: tablet.value ? 20.h : 10.h,
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 9,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ReusableSearchBox(
                            searchHint: 'Search Incomplete Order Number',
                            borderWidth: 1.w,
                            onSearchTap: (query) async {
                              if (query.toString().trim().isNotEmpty) {
                                BlocProvider.of<QuickOrderBloc>(context).add(
                                  QuickOrderSearchOrderEvent(
                                    orderNumber: query,
                                    isOrder: true,
                                  ),
                                );
                              }
                            },
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          state is QuickOrderLoadingState
                              ? ListView.separated(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return QuickOrderSkeleten();
                                  },
                                  separatorBuilder: (context, index) => SizedBox(
                                    height: 20.h,
                                  ),
                                  itemCount: 6,
                                )
                              : ListView.separated(
                                  padding: EdgeInsets.only(bottom: 30.h),
                                  separatorBuilder: (context, index) => SizedBox(
                                    height: 20.h,
                                  ),
                                  shrinkWrap: true,
                                  itemCount: quickOrder.length,
                                  physics: BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return Stack(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 18.h,
                                            horizontal: 20.w,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15.r),
                                            border: Border.all(
                                              width: 1.w,
                                              color: Color(0xffE8E6EA),
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: () {
                                              handlePageNavigation(index);
                                            },
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Opacity(
                                                      opacity: !enabled(index) ? 0.2 : 1,
                                                      child: quickOrder[index].image,
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    ReusableText(
                                                      text: quickOrder[index].title,
                                                      textStyle: TextStyle(
                                                        fontSize: tablet.value ? 18.sp : 14.sp,
                                                        fontWeight: FontWeight.w700,
                                                        fontFamily: AppFont.poppins,
                                                        color: !enabled(index)
                                                            ? Color(0xff000000).withValues(alpha: 0.2)
                                                            : AppColor.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Icon(
                                                  Icons.arrow_forward_ios_sharp,
                                                  color: !enabled(index)
                                                      ? Color(0xff000000).withValues(alpha: 0.2)
                                                      : AppColor.pinkButton,
                                                  size: tablet.value ? 24.sp : 18.sp,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        showComplete(index)
                                            ? Positioned(
                                                top: 0,
                                                right: 0,
                                                child: ReusableSvg(
                                                  imageName: SvgImages.done,
                                                  width: tablet.value ? 26.w : 24.w,
                                                  height: tablet.value ? 26.w : 24.w,
                                                  fit: BoxFit.fitWidth,
                                                ),
                                              )
                                            : SizedBox.shrink(),
                                        !enabled(index)
                                            ? Container(
                                                width: double.maxFinite,
                                                height: 62.h,
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 18.h,
                                                  horizontal: 20.w,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(15.r),
                                                  color: Colors.transparent,
                                                ),
                                              )
                                            : SizedBox.shrink()
                                      ],
                                    );
                                  },
                                ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: tablet.value ? 25.h : 15.h,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
