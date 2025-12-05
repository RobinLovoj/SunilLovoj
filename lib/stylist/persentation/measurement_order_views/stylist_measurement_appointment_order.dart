import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/mock_data/quick_order_list.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/mock_data/mock_data.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';

class StylistMeasurementAppointmentOrder extends HookWidget {
  final Appointment apointment;
  const StylistMeasurementAppointmentOrder({super.key, required this.apointment});

  @override
  Widget build(BuildContext context) {
    var cartData = useState<List<StylistMeasurementCart>>([]);
    var customerData = useState<AppointmentCustomerData>(AppointmentCustomerData());
    final tablet = useListenable(isTablet);
    // Rebuild when global order state changes (e.g., after saving alteration)
    // ignore: unused_local_variable
    final orderListenable = useListenable(QuickOrderFormState().order);
    useEffect(() {
      Future.microtask(() {
        if (apointment.customerData != null) {
          customerData.value = apointment.customerData!;
          QuickOrderFormState().order.value.appointemnt = apointment;
          QuickOrderFormState().order.value.orderCustomer = OrderCustomer(
            name: customerData.value.name,
            email: customerData.value.email,
            mobileNumber: customerData.value.mobileNumber,
            id: customerData.value.id,
          );
          // Capture the backend order id from the appointment for later API calls
          QuickOrderFormState().order.value.id = apointment.orderId;
          QuickOrderFormState().order.notifyListeners();
          // Persist in StylistBloc for downstream pages (e.g., Alteration)
          final sBloc = BlocProvider.of<StylistBloc>(context);
          sBloc.selectedCustomerId = apointment.customerData!.id;
          sBloc.selectedAppointmentId = apointment.id;
          BlocProvider.of<StylistBloc>(context).add(StylistMeasurementOrderDetailsEvent(
              customerId: apointment.customerData!.id ?? '', appointmentId: apointment.id ?? ''));
        }
      });
      return null;
    }, []);

    bool showComplete(int index) {
      print("🔍 DEBUG: showComplete called for index: $index");
      
      switch (index) {
        case 0:
          final customerComplete = QuickOrderFormState().order.value.orderCustomer != null &&
              QuickOrderFormState().order.value.orderCustomer!.id!.isNotEmpty;
          print("🔍 DEBUG: Case 0 (Customer) - Complete: $customerComplete");
          return customerComplete;
          
        case 1:
          final productsComplete = QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
              QuickOrderFormState().order.value.orderProduct!.every(
                    (element) => element.id != null && element.id!.isNotEmpty,
                  );
          print("🔍 DEBUG: Case 1 (Products) - Complete: $productsComplete");
          return productsComplete;
          
        case 2:
          final alterationComplete = QuickOrderFormState().order.value.orderAlteration != null &&
              QuickOrderFormState().order.value.orderAlteration!.isNotEmpty &&
              QuickOrderFormState().order.value.orderAlteration!.every(
                    (element) => (element.alterProductName != null &&
                        element.alterProductName!.isNotEmpty &&
                        ((element.alterbackImages != null && element.alterbackImages!.isNotEmpty) ||
                            (element.alterfrontImages != null && element.alterfrontImages!.isNotEmpty))),
                  );
          print("🔍 DEBUG: Case 2 (Alteration) - Complete: $alterationComplete");
          return alterationComplete;
          
        case 3:
          // Case 3: Contrast - check if any product has contrast
          final hasContrast = QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
              QuickOrderFormState().order.value.orderProduct!.any((element) =>
                  element.appointmentContrast != null && element.appointmentContrast!.isNotEmpty);
          
          print("🔍 DEBUG: Case 3 (Contrast) - hasContrast: $hasContrast");
          return hasContrast;
          
        case 4:
          print("🔍 DEBUG: ===== Case 4 (Measurement & Instruction) Analysis =====");
          
          // Check if any product has measurements or instructions
          final hasProductMeasurements = QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
              QuickOrderFormState().order.value.orderProduct!.any((element) {
                final hasCustom = element.orderProductMeasuremnet != null &&
                    ((element.orderProductMeasuremnet!.custom != null && element.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                        (element.orderProductMeasuremnet!.voiceNote != null && element.orderProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                        (element.orderProductMeasuremnet!.readymade != null && element.orderProductMeasuremnet!.readymade!.isNotEmpty));
                
                final hasInstructions = element.ordereProductSpeacialInstruction != null &&
                    element.ordereProductSpeacialInstruction!.isNotEmpty &&
                    element.ordereProductSpeacialInstruction!.any((e) =>
                        (e.pictures != null && e.pictures!.isNotEmpty) ||
                        (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                        (e.notes != null && e.notes!.isNotEmpty) ||
                        (e.drawings != null && e.drawings!.isNotEmpty));
                
                print("🔍 DEBUG: Product ${element.category}: hasCustom=$hasCustom, hasInstructions=$hasInstructions");
                return hasCustom || hasInstructions;
              });
          
          // Check if any alteration has measurements or instructions
          final hasAlterationMeasurements = QuickOrderFormState().order.value.orderAlteration != null &&
              QuickOrderFormState().order.value.orderAlteration!.isNotEmpty &&
              QuickOrderFormState().order.value.orderAlteration!.any((element) {
                final hasCustom = element.alterProductMeasuremnet != null &&
                    ((element.alterProductMeasuremnet!.custom != null && element.alterProductMeasuremnet!.custom!.isNotEmpty) ||
                        (element.alterProductMeasuremnet!.voiceNote != null && element.alterProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                        (element.alterProductMeasuremnet!.readymade != null && element.alterProductMeasuremnet!.readymade!.isNotEmpty));
                
                final hasInstructions = element.alterProductSpeacialInstruction != null &&
                    element.alterProductSpeacialInstruction!.isNotEmpty &&
                    element.alterProductSpeacialInstruction!.any((e) =>
                        (e.pictures != null && e.pictures!.isNotEmpty) ||
                        (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                        (e.notes != null && e.notes!.isNotEmpty) ||
                        (e.drawings != null && e.drawings!.isNotEmpty));
                
                print("🔍 DEBUG: Alteration ${element.alterProductName}: hasCustom=$hasCustom, hasInstructions=$hasInstructions");
                return hasCustom || hasInstructions;
              });
          
          final result = hasProductMeasurements || hasAlterationMeasurements;
          print("🔍 DEBUG: Case 4 (Measurement & Instruction) - hasProductMeasurements: $hasProductMeasurements, hasAlterationMeasurements: $hasAlterationMeasurements, Final Result: $result");
          print("🔍 DEBUG: ===== Case 4 Analysis End =====");
          
          // Show tick if either products or alterations have measurements/instructions
          return result;
          
        case 5:
          final billComplete = QuickOrderFormState().order.value.isBill == true;
          print("🔍 DEBUG: Case 5 (Bill & Invoice) - Complete: $billComplete");
          return billComplete;
          
        default:
          print("🔍 DEBUG: Case $index - Default: false");
          return false;
      }
    }

    bool enabled(int index) {
      // Alteration card (index 2) should always be enabled
      if (index == 2) {
        return true;
      }
      
      final int normalizedIndex = index >= 2 ? index + 1 : index;
      switch (normalizedIndex) {
        case 3:
          return (QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty);
        case 4:
          return (QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.every((p) {
                return p.fabricQuantiy != null || p.customerfabricQuantiy != null;
              }));
        case 5:
          return true;
        default:
          return true;
      }
    }

    void handlePageNavigation(int index) {
      switch (index) {
        case 0:
          context.push(AppRouteName.stylistCustomizeCustomerPage);
          break;
        case 1:
          context.push(AppRouteName.stylistCustomizeProductPage);
          break;
        case 2: // Alteration
          context.push(AppRouteName.stylistAlteration);
          break;
        case 3:
          // hidden
          break;
        case 4: // Measurement & Instruction
          if (enabled(3)) {
            context.push("${AppRouteName.stylistCustomizeMeasurementPage}?type=measurement");
          }
          break;
        case 5: // Bill & Invoice
          context.push(AppRouteName.stylistbilInvoice);
          break;
        default:
      }
    }

    return Material(
      child: Stack(
        children: [
          Scaffold(
            appBar: ReusableAppBar(
              shadowColor: Color(0xff333333).withValues(alpha: 0.3),
              centerTitle: false,
              leading: ReusablebackButton(),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReusableText(
                    text: '${apointment.appointment_number}',
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff252836),
                  ),
                  ReusableText(
                    text: 'In-Person',
                    fontSize: tablet.value ? 14.sp : 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  )
                ],
              ),
            ),
            body: SafeArea(
              child: BlocConsumer<StylistBloc, StylistState>(
                listener: (context, state) {
                  if (state is StylistMeasurementOrderDetailsState) {
                    cartData.value = state.cartData.cart ?? [];
                    cartData.notifyListeners();
                  }
                },
                builder: (context, state) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),
                        Expanded(
                          flex: 9,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                state is StylistMeasurementLoadingState?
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
                                        itemCount: 7,
                                      )
                                    : ListView.builder(
                                        padding: EdgeInsets.only(bottom: 30.h),
                                        shrinkWrap: true,
                                        itemCount: StylistHelperClass().stylistOrderOptionList.length,
                                        physics: BouncingScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          QuickOrderList item = StylistHelperClass().stylistOrderOptionList[index];

                                          bool isComplete = showComplete(index);
                                          bool notEnabled = !enabled(index);
                                          // Hide Contrast card (index 3) but show Measurement & Instruction (index 4)
                                          if (index == 3) {
                                            return SizedBox.shrink();
                                          }
                                          return Container(
                                                  margin: EdgeInsets.only(bottom: 20.h),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                          vertical: tablet.value ? 26.h : 18.h,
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
                                                                    child: item.image,
                                                                  ),
                                                                  SizedBox(
                                                                    width: 20.w,
                                                                  ),
                                                                  ReusableText(
                                                                    text: item.title,
                                                                    textStyle: TextStyle(
                                                                      fontSize: tablet.value ? 16.sp : 14.sp,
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
                                                                size: tablet.value ? 20.sp : 18.sp,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      isComplete
                                                          ? Positioned(
                                                              top: 0,
                                                              right: 0,
                                                              child: ReusableSvg(
                                                                imageName: SvgImages.done,
                                                                height: 24.h,
                                                                width: 24.h,
                                                                fit: BoxFit.cover,
                                                              ),
                                                            )
                                                          : SizedBox.shrink(),
                                                      notEnabled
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
                                                  ),
                                                );
                                        },
                                      ),
                              ],
                            ),
                          ),
                        ),
                        ReusableButton(
                          hight: 47.h,
                          width: 329.w,
                          onPressed: () {
                            if (QuickOrderFormState().order.value.isBill == true) {
                              final String expectd_date = QuickOrderFormState()
                                      .order
                                      .value
                                      .bill
                                      ?.deliveryDateController
                                      .text
                                      .replaceAll('-', '/') ??
                                  '';
                              final String payment = QuickOrderFormState()
                                      .order
                                      .value
                                      .bill
                                      ?.paymentCostController
                                      .text
                                      .trim()
                                      .replaceAll('₹', '') ??
                                  '0';
                              BlocProvider.of<StylistBloc>(context).add(
                                StylistCompleteOrderEvent(
                                  context: context,
                                  appointment: QuickOrderFormState().order.value.appointemnt!,
                                  expectedDate: expectd_date,
                                  tax: 0,
                                  advance_payment: payment,
                                  txnId: QuickOrderFormState().order.value.bill?.transactionIdController.text,
                                ),
                              );
                            }
                          },
                          isLoading: state is StylistOrderComplettingState,
                          text: "Complete Order",
                          textColor: AppColor.white,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          spreadRadius: 1.r,
                          isBoxDecoration: true,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          ValueListenableBuilder(
              valueListenable: context.read<DrawerCubit>().loadingOrder,
              builder: (context, value, child) {
                return value.status == OrderStatusEnum.loading
                    ? Container(
                        width: double.maxFinite,
                        height: double.maxFinite,
                        color: Colors.black.withValues(alpha: 0.9),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            LoadingAnimationWidget.discreteCircle(
                              color: AppColor.pinkButton,
                              size: 120.sp,
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            ReusableText(
                              text: "Please Hold on....",
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.poppins,
                              color: AppColor.white,
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ReusableText(
                              text: "We are processing your order.",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                              color: AppColor.white,
                            ),
                          ],
                        ),
                      )
                    : value.status == OrderStatusEnum.error
                        ? Container(
                            width: double.maxFinite,
                            height: double.maxFinite,
                            color: Colors.black.withValues(alpha: 0.9),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Lottie.asset(
                                  'assets/json/order_error.json',
                                  width: 450.w,
                                  height: 350.h,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                ReusableText(
                                  text: "Oopsie!!!",
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.white,
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                ReusableText(
                                  text: "${value.message}",
                                  fontSize: 14.sp,
                                  maxLines: 10,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.white,
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                ReusableButton(
                                  onPressed: () {
                                    BlocProvider.of<DrawerCubit>(context).loadingOrderCubit(
                                        QuikcOrderStatusEnum(status: OrderStatusEnum.idle, message: ''));
                                    // BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
                                  },
                                  text: 'Continue',
                                  width: 150.w,
                                  hight: 47.h,
                                )
                              ],
                            ),
                          )
                        : value.status == OrderStatusEnum.incomplete
                            ? Container(
                                width: double.maxFinite,
                                height: double.maxFinite,
                                color: Colors.black.withValues(alpha: 0.9),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Lottie.asset(
                                      'assets/json/order_success.json',
                                      width: 450.w,
                                      height: 350.h,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ReusableText(
                                          text: "Order",
                                          fontSize: 26.sp,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.white,
                                        ),
                                        ReusableText(
                                          text: "  ${value.orderNumber}",
                                          fontSize: 22.sp,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.pinkButton,
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ReusableText(
                                      text: "Saved for later Successfully...",
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                      color: AppColor.white,
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    ReusableButton(
                                      onPressed: () {
                                        BlocProvider.of<DrawerCubit>(context).loadingOrderCubit(
                                            QuikcOrderStatusEnum(status: OrderStatusEnum.idle, message: ''));
                                      },
                                      text: 'Continue',
                                      width: 150.w,
                                      hight: 47.h,
                                    )
                                  ],
                                ),
                              )
                            : value.status == OrderStatusEnum.sucess
                                ? Container(
                                    width: double.maxFinite,
                                    height: double.maxFinite,
                                    color: Colors.black.withValues(alpha: 0.9),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Lottie.asset(
                                          'assets/json/order_success.json',
                                          width: 450.w,
                                          height: 350.h,
                                          fit: BoxFit.cover,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            ReusableText(
                                              text: "Order",
                                              fontSize: 26.sp,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: AppFont.poppins,
                                              color: AppColor.white,
                                            ),
                                            ReusableText(
                                              text: "  ${value.orderNumber}",
                                              fontSize: 22.sp,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: AppFont.poppins,
                                              color: AppColor.pinkButton,
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        ReusableText(
                                          text: "Placed Successfully...",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.white,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableButton(
                                          onPressed: () {
                                            BlocProvider.of<DrawerCubit>(context).loadingOrderCubit(
                                                QuikcOrderStatusEnum(status: OrderStatusEnum.idle, message: ''));
                                            QuickOrderFormState().clearALl();
                                            context.replace(AppRouteName.stylistHomePage);
                                          },
                                          text: 'Continue',
                                          width: 150.w,
                                          hight: 47.h,
                                        )
                                      ],
                                    ),
                                  )
                                : SizedBox();
              })
        ],
      ),
    );
  }
}
