import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/3dmodel/presentation/my_model_viwer.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/appointment/appointment_page.dart';
import 'package:lovoj/dashbord/presentation/dashboard_page.dart';
import 'package:lovoj/fabric/presentation/fabric_setting.dart';
import 'package:lovoj/fabric_home/presentation/fabric_home.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_page.dart';
import 'package:lovoj/find_fabric/presentation/find_fabric.dart';
import 'package:lovoj/help_and_support/presentation/help_page.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/presentation/new_home_page.dart';
import 'package:lovoj/my_order_screens/presentation/my_order_list_page.dart';
import 'package:lovoj/my_order_screens/presentation/my_order_page.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/quick_order/presentation/quick_order_page.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/sales_module/presentation/sales_my_order_page.dart';
import 'package:lovoj/setting/setting_page.dart';

class ScreenList {
  ScreenList({required this.screen, required this.title, this.isCentered = true});
  Widget screen;
  Widget Function(bool isTablet) title;
  bool isCentered;
}

List<ScreenList> designerScreens = [
  ScreenList(
      screen: NewHomePage(),
      title: (isTablet) => ReusableSvg(
            imageName: SvgImages.appHomeLogo,
            height: isTablet ? 40.h : 30.h,
            width: isTablet ? 150.w : 100.w,
            fit: BoxFit.contain,
          ),
      isCentered: true),
  ScreenList(
    screen: FindFabricPage(),
    title: (isTablet) => ReusableSvg(
      imageName: SvgImages.appHomeLogo,
      height: isTablet ? 40.h : 30.h,
      width: isTablet ? 150.w : 100.w,
      fit: BoxFit.contain,
    ),
    isCentered: true,
  ),
  ScreenList(
    screen: DashboardPage(),
    title: (isTablet) => ReusableText(
      text: 'Dashboard',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
      screen: ThreeDModelViewer(),
      title: (isTablet) => ReusableText(
            text: '3D VIew',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: Container(),
      title: (isTablet) => ReusableText(
            text: 'Man 3D Model',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: QuickOrderPage(),
      title: (isTablet) => ReusableText(
            text: 'Quick Order',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
    screen: MyOrderScreenNew(
      isDelete: false,
    ),
    title: (isTablet) => ReusableText(
      text: 'My Orders',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
      screen: AppointmentPage(),
      title: (isTablet) => ReusableText(
            text: 'Appointment',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: SettingPage(),
      title: (isTablet) => ReusableText(
            text: 'Settings',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  // Old My Orders list (opens details on tap)
  ScreenList(
    screen: MyOrderListPage(),
    title: (isTablet) => ReusableText(
      text: 'My Orders',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  // ScreenList(
  //   screen: HelpPage(),
  //   // screen: ImageDownload(),
  //   title: ReusableText(
  //     text: 'Help',
  //     fontSize: isTablet ? 24.sp :18.sp,
  //     fontWeight: FontWeight.w500,
  //     color: Color(0xff252836),
  //   ),
  // ),
];

// Sales Module Screen

List<ScreenList> salesScreens = [
  ScreenList(
      screen: NewHomePage(),
      title: (isTablet) => ReusableSvg(
            imageName: SvgImages.appHomeLogo,
            height: isTablet ? 40.h : 30.h,
            width: isTablet ? 150.w : 100.w,
            fit: BoxFit.contain,
          ),
      isCentered: true),
  ScreenList(
    screen: FindFabricPage(),
    title: (isTablet) => ReusableSvg(
      imageName: SvgImages.appHomeLogo,
      height: isTablet ? 40.h : 30.h,
      width: isTablet ? 150.w : 100.w,
      fit: BoxFit.contain,
    ),
    isCentered: true,
  ),
  ScreenList(
      screen: ThreeDModelViewer(),
      title: (isTablet) => ReusableText(
            text: '3D VIew',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: Container(),
      title: (isTablet) => ReusableText(
            text: 'Man 3D Model',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: QuickOrderPage(),
      title: (isTablet) => ReusableText(
            text: 'Quick Order',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: SalesMyOrderPage(
        onDateSelected: (selectedDate) {
          print(selectedDate);
        },
        curStep: 6,
        stepCompleteColor: Color(0xff009F10),
        totalSteps: 6,
      ),
      title: (isTablet) => ReusableText(
            text: 'My Orders',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: AppointmentPage(),
      title: (isTablet) => ReusableText(
            text: 'Appointment',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  // ScreenList(
  //   screen: HelpPage(),
  //   title: ReusableText(
  //     text: 'Help',
  //     fontSize: isTablet ? 24.sp :18.sp,
  //     fontWeight: FontWeight.w500,
  //     color: Color(0xff252836),
  //   ),
  // ),
];

// Manager Screens

List<ScreenList> managerScreens = [
  ScreenList(
      screen: NewHomePage(),
      title: (isTablet) => ReusableSvg(
            imageName: SvgImages.appHomeLogo,
            height: isTablet ? 40.h : 30.h,
            width: isTablet ? 150.w : 100.w,
            fit: BoxFit.contain,
          ),
      isCentered: true),
  ScreenList(
    screen: FindFabricPage(),
    title: (isTablet) => ReusableSvg(
      imageName: SvgImages.appHomeLogo,
      height: isTablet ? 40.h : 30.h,
      width: isTablet ? 150.w : 100.w,
      fit: BoxFit.contain,
    ),
    isCentered: true,
  ),
  ScreenList(
    screen: DashboardPage(),
    title: (isTablet) => ReusableText(
      text: 'Dashboard',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
      screen: ThreeDModelViewer(),
      title: (isTablet) => ReusableText(
            text: '3D VIew',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: Container(),
      title: (isTablet) => ReusableText(
            text: 'Man 3D Model',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: QuickOrderPage(),
      title: (isTablet) => ReusableText(
            text: 'Quick Order',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: MyOrderScreenNew(
        isDelete: false,
      ),
      title: (isTablet) => ReusableText(
            text: 'My Orders',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
      screen: AppointmentPage(),
      title: (isTablet) => ReusableText(
            text: 'Appointment',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  // ScreenList(
  //   screen: HelpPage(),
  //   title: ReusableText(
  //     text: 'Help',
  //     fontSize: isTablet ? 24.sp :18.sp,
  //     fontWeight: FontWeight.w500,
  //     color: Color(0xff252836),
  //   ),
  // ),
];

List<ScreenList> fabricScreens = [
  ScreenList(
    screen: FabricHomePage(),
    title: (isTablet) => ReusableSvg(imageName: SvgImages.appHomeLogo,
    height: isTablet ? 40.h : 30.h,
      width: isTablet ? 150.w : 100.w,
      fit: BoxFit.contain,
    ),
    isCentered: true,
  ),
  // ScreenList(
  //   screen: FindStorePage(),
  //   title: ReusableSvg(imageName: SvgImages.appHomeLogo),
  //   isCentered: true,
  // ),
  ScreenList(
    screen: DashboardPage(
      showCalendar: false,
    ),
    title: (isTablet) => ReusableText(
      text: 'Dashboard',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
    screen: FabricQuickOrderPage(),
    title: (isTablet) => ReusableText(
      text: 'My Order',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
    screen: FabricSettingPage(),
    title: (isTablet) => ReusableText(
      text: 'Fabric Setup',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),

  ScreenList(
    screen: Container(),
    title: (isTablet) => ReusableText(
      text: 'Supplier',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  // ScreenList(
  //   screen: CustomerListPage(),
  //   title: ReusableText(
  //     text: 'Customer',
  //     fontSize: isTablet ? 24.sp :18.sp,
  //     fontWeight: FontWeight.w500,
  //     color: Color(0xff252836),
  //   ),
  // ),

  ScreenList(
    screen: Container(),
    title: (isTablet) => ReusableText(
      text: 'POS',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
  ScreenList(
      screen: SettingPage(),
      title: (isTablet) => ReusableText(
            text: 'Settings',
            fontSize: isTablet ? 24.sp : 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          )),
  ScreenList(
    screen: HelpPage(),
    title: (isTablet) => ReusableText(
      text: 'Help',
      fontSize: isTablet ? 24.sp : 18.sp,
      fontWeight: FontWeight.w500,
      color: Color(0xff252836),
    ),
  ),
];

bool pageChangable() {
  bool haveProducts = QuickOrderFormState().order.value.orderProduct != null &&
      QuickOrderFormState().order.value.orderProduct!.isNotEmpty;
  bool haveAlteration = QuickOrderFormState().order.value.orderAlteration != null &&
      QuickOrderFormState().order.value.orderAlteration!.isNotEmpty;
  bool haveReadyMade = QuickOrderFormState().order.value.orderReadyMade != null &&
      QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty;
  bool haveAccessories = QuickOrderFormState().order.value.orderAccessories != null &&
      QuickOrderFormState().order.value.orderAccessories!.isNotEmpty;
  bool isMarked = QuickOrderFormState().order.value.isMarked ?? false;
  return isMarked || (!haveProducts && !haveAccessories && !haveAlteration && !haveReadyMade);
}

Future<bool> changePageOrExit({int currentIndex = 0}) async {
  debugPrint("${route_history.value}");
  BuildContext? ctx = sl<NavigationService>().navigatorKey.currentContext;

  if (ctx != null && ctx.mounted) {
    switch (currentIndex) {
      case 0:
        return showExitPopup(ctx);
      case 5:
        if (pageChangable()) {
          ctx.read<DrawerCubit>().isHome = true;
          ctx.read<DrawerCubit>().currentIndex = 0;
        } else {
          bool? isDiscard = await discardOrderAlert(ctx);
          debugPrint("Discrord $isDiscard");
          if (isDiscard == true) {
            ctx.read<DrawerCubit>().isHome = true;
            ctx.read<DrawerCubit>().currentIndex = 0;
          }
        }
        return false;
      default:
        BlocProvider.of<DrawerCubit>(ctx).changepageCubit(0);
        return false;
    }
  } else {
    debugPrint("Context is null");
    return false;
  }
}

Future<bool?> discardOrderAlert(BuildContext ctx) async {
  return await ReusableDailog(
      context: ctx,
      alertTitle: ReusableText(
        text: "Order Discard",
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        fontFamily: AppFont.poppins,
      ),
      alertContent: ReusableText(
        text: "Are you sure you want leave this Page. By leaving order details will be discarded",
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        fontFamily: AppFont.poppins,
        maxLines: 4,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      alertActions: [
        ReusableButton(
          width: 80.w,
          hight: 45.h,
          onPressed: () {
            BlocProvider.of<QuickOrderBloc>(ctx).add(
              QuickOrderDiscardEvent(
                customerId: QuickOrderFormState().order.value.orderCustomer!.id!,
              ),
            );
            clearBillForm();
            QuickOrderFormState().clearALl();
            Navigator.pop(ctx, true);
          },
          text: "Yes",
        ),
        ReusableButton(
          width: 80.w,
          hight: 45.h,
          buttonBackgroundColor: Colors.white,
          borderSideColor: AppColor.pinkButton,
          textColor: AppColor.pinkButton,
          onPressed: () {
            Navigator.pop(ctx, false);
          },
          text: "No",
        )
      ]).alert<bool>();
}
