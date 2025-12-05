import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_order_measurement_alteration.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_order_measurement_product.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickOrderMeasurementAndInstruction extends HookWidget {
  const QuickOrderMeasurementAndInstruction({super.key});

  @override
  Widget build(BuildContext context) {
    var _currentIndex = useState<int>(0);
    final tablet = useListenable(isTablet);

    useEffect(() {
      Future.microtask(() {
        if (QuickOrderFormState().order.value.orderProduct != null &&
            QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
          _currentIndex.value = 0;
        } else {
          _currentIndex.value = 1;
        }
      });
      return null;
    }, []);

    var allDone = useCallback((int index) {
      return index == 0
          ? QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
              QuickOrderFormState().order.value.orderProduct!.every((element) => (element.orderProductMeasuremnet != null &&
                      ((element.orderProductMeasuremnet!.custom != null && element.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                          (element.orderProductMeasuremnet!.voiceNote != null &&
                              element.orderProductMeasuremnet!.voiceNote!
                                  .isNotEmpty) ||
                          (element.orderProductMeasuremnet!.readymade != null &&
                              element.orderProductMeasuremnet!.readymade!
                                  .isNotEmpty)) ||
                  (element.ordereProductSpeacialInstruction != null &&
                      element.ordereProductSpeacialInstruction!.any((e) =>
                          (e.notes != null && e.notes!.isNotEmpty) ||
                          (e.pictures != null && e.pictures!.isNotEmpty) ||
                          (e.voiceNotes != null && e.voiceNotes!.isNotEmpty)))))
          : QuickOrderFormState().order.value.orderAlteration != null &&
              QuickOrderFormState().order.value.orderAlteration!.isNotEmpty &&
              QuickOrderFormState().order.value.orderAlteration!.every((element) => (element.alterProductMeasuremnet != null && ((element.alterProductMeasuremnet!.custom != null && element.alterProductMeasuremnet!.custom!.isNotEmpty) || (element.alterProductMeasuremnet!.voiceNote != null && element.alterProductMeasuremnet!.voiceNote!.isNotEmpty) || (element.alterProductMeasuremnet!.readymade != null && element.alterProductMeasuremnet!.readymade!.isNotEmpty)) || (element.alterProductSpeacialInstruction != null && element.alterProductSpeacialInstruction!.any((e) => (e.notes != null && e.notes!.isNotEmpty) || (e.pictures != null && e.pictures!.isNotEmpty) || (e.voiceNotes != null && e.voiceNotes!.isNotEmpty)))));
    }, [
      QuickOrderFormState().order.value.orderProduct,
      QuickOrderFormState().order.value.orderAlteration
    ]);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Measurement/Spl. Instruction',
          fontSize: tablet.value ? 24.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                if (((QuickOrderFormState().order.value.orderProduct?.length ??
                            0) >
                        0) &&
                    ((QuickOrderFormState()
                                .order
                                .value
                                .orderAlteration
                                ?.length ??
                            0) >
                        0))
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 10.h,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () {
                                _currentIndex.value = 0;
                                _currentIndex.notifyListeners();
                              },
                              child: AnimatedContainer(
                                width: tablet.value ? 260.w : 160.w,
                                height: tablet.value ? 52.h : 47.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    12.r,
                                  ),
                                  color: _currentIndex.value == 0
                                      ? AppColor.pinkButton
                                      : Colors.white,
                                  border: Border.all(
                                    width: 1.w,
                                    color: _currentIndex.value == 0
                                        ? AppColor.white
                                        : AppColor.pinkButton,
                                  ),
                                ),
                                duration: Duration(milliseconds: 700),
                                child: Center(
                                  child: ReusableText(
                                    text: 'Product',
                                    fontSize: tablet.value ? 18.sp : 14.sp,
                                    color: _currentIndex.value == 0
                                        ? AppColor.white
                                        : AppColor.pinkButton,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -5,
                              right: 0,
                              child: Container(
                                padding: EdgeInsets.all(4.w),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: allDone(0)
                                      ? Colors.green
                                      : _currentIndex.value == 1
                                          ? AppColor.pinkButton
                                          : Colors.white,
                                  border: Border.all(
                                    width: 0.5.w,
                                    color: allDone(0)
                                        ? Colors.green
                                        : _currentIndex.value == 01
                                            ? AppColor.white
                                            : AppColor.pinkButton,
                                  ),
                                ),
                                child: Center(
                                  child: ReusableText(
                                    text:
                                        "${QuickOrderFormState().order.value.orderProduct?.length ?? 0}",
                                    fontSize: tablet.value ? 13.sp : 10.sp,
                                    fontWeight: FontWeight.w400,
                                    color: allDone(0)
                                        ? Colors.white
                                        : _currentIndex.value == 1
                                            ? AppColor.white
                                            : AppColor.pinkButton,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () {
                                _currentIndex.value = 1;
                                _currentIndex.notifyListeners();
                              },
                              child: AnimatedContainer(
                                width: tablet.value ? 260.w : 160.w,
                                height: tablet.value ? 52.h : 47.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    12.r,
                                  ),
                                  color: _currentIndex.value == 1
                                      ? AppColor.pinkButton
                                      : Colors.white,
                                  border: Border.all(
                                    width: 1.w,
                                    color: _currentIndex.value == 1
                                        ? AppColor.white
                                        : AppColor.pinkButton,
                                  ),
                                ),
                                duration: Duration(milliseconds: 700),
                                child: Center(
                                  child: ReusableText(
                                    text: 'Alteration',
                                    fontSize: tablet.value ? 18.sp : 14.sp,
                                    color: _currentIndex.value == 1
                                        ? AppColor.white
                                        : AppColor.pinkButton,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -5,
                              right: 0,
                              child: Container(
                                padding: EdgeInsets.all(4.w),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: allDone(1)
                                      ? Colors.green
                                      : _currentIndex.value == 0
                                          ? AppColor.pinkButton
                                          : Colors.white,
                                  border: Border.all(
                                    width: 0.5.w,
                                    color: allDone(1)
                                        ? Colors.green
                                        : _currentIndex.value == 0
                                            ? AppColor.white
                                            : AppColor.pinkButton,
                                  ),
                                ),
                                child: Center(
                                  child: ReusableText(
                                    text:
                                        "${QuickOrderFormState().order.value.orderAlteration?.length ?? 0}",
                                    fontSize: tablet.value ? 13.sp : 10.sp,
                                    fontWeight: FontWeight.w400,
                                    color: allDone(1)
                                        ? Colors.white
                                        : _currentIndex.value == 0
                                            ? AppColor.white
                                            : AppColor.pinkButton,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex.value,
                    children: [
                      QuickOrderMeasurementProduct(
                        state: state,
                      ),
                      QuickOrderMeasurementAlteration(
                        state: state,
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
