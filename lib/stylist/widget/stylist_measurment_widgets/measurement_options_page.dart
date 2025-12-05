// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_measurement_main.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class StylistMeasurementMainPage extends HookWidget {
  StylistMeasurementMainPage({super.key, required this.index, required this.type});
  final String type;
  final String index;

  bool showComplete(int i) {
    if (type == 'product') {
      // Add safety check for orderProduct
      final orderProductList = QuickOrderFormState().order.value.orderProduct;
      if (orderProductList == null || orderProductList.isEmpty) {
        return false;
      }
      
      final parsedIndex = int.tryParse(index) ?? 0;
      if (parsedIndex < 0 || parsedIndex >= orderProductList.length) {
        debugPrint("Error: Index $parsedIndex is out of bounds for orderProduct list with length ${orderProductList.length}");
        return false;
      }
      
      var _p = orderProductList[parsedIndex];
      switch (i) {
        case 0:
          return _p.orderProductMeasuremnet != null &&
              _p.orderProductMeasuremnet!.custom != null &&
              _p.orderProductMeasuremnet!.custom!.isNotEmpty;
        case 1:
          return _p.orderProductMeasuremnet != null &&
              _p.orderProductMeasuremnet!.voiceNote != null &&
              _p.orderProductMeasuremnet!.voiceNote!.isNotEmpty;
        case 4:
          return _p.orderProductMeasuremnet != null &&
              _p.orderProductMeasuremnet!.readymade != null &&
              _p.orderProductMeasuremnet!.readymade!.isNotEmpty;

        default:
          return false;
      }
    } else {
      // Add safety check for orderAlteration
      final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
      if (orderAlterationList == null || orderAlterationList.isEmpty) {
        return false;
      }
      
      final parsedIndex = int.tryParse(index) ?? 0;
      if (parsedIndex < 0 || parsedIndex >= orderAlterationList.length) {
        debugPrint("Error: Index $parsedIndex is out of bounds for orderAlteration list with length ${orderAlterationList.length}");
        return false;
      }
      
      var _p = orderAlterationList[parsedIndex];
      switch (i) {
        case 0:
          return _p.alterProductMeasuremnet != null &&
              _p.alterProductMeasuremnet!.custom != null &&
              _p.alterProductMeasuremnet!.custom!.isNotEmpty;
        case 1:
          return _p.alterProductMeasuremnet != null &&
              _p.alterProductMeasuremnet!.voiceNote != null &&
              _p.alterProductMeasuremnet!.voiceNote!.isNotEmpty;
        case 4:
          return _p.alterProductMeasuremnet != null &&
              _p.alterProductMeasuremnet!.readymade != null &&
              _p.alterProductMeasuremnet!.readymade!.isNotEmpty;

        default:
          return false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Measurments',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisExtent: tablet.value ? 220.h : 165.h,
              crossAxisCount: 2,
              crossAxisSpacing: tablet.value ? 10.w : 50.w,
              mainAxisSpacing: tablet.value ? 20.h : 10.h,
            ),
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: tablet.value ? 34.h : 24.h),
            itemCount: quickOrderMeasurementList.length,
            itemBuilder: (BuildContext context, int gridIndex) {
              return InkWell(
                onTap: () {
                  switch (gridIndex) {
                    case 0:
                      // Add safety check before navigation
                      if (type == 'product') {
                        final orderProductList = QuickOrderFormState().order.value.orderProduct;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderProductList != null && parsedIndex >= 0 && parsedIndex < orderProductList.length) {
                          context.push("${AppRouteName.stylistmeasurmentCustom}/${index}/${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid product index. Cannot access measurements.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } else {
                        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderAlterationList != null && parsedIndex >= 0 && parsedIndex < orderAlterationList.length) {
                          context.push("${AppRouteName.stylistmeasurmentCustom}/${index}/${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid alteration index. Cannot access measurements.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                      break;
                    case 1:
                      // Add safety check before navigation
                      if (type == 'product') {
                        final orderProductList = QuickOrderFormState().order.value.orderProduct;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderProductList != null && parsedIndex >= 0 && parsedIndex < orderProductList.length) {
                          context.push("${AppRouteName.stylistMeasurementVoiceNotePage}?index=${index}&type=${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid product index. Cannot access voice notes.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } else {
                        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderAlterationList != null && parsedIndex >= 0 && parsedIndex < orderAlterationList.length) {
                          context.push("${AppRouteName.stylistMeasurementVoiceNotePage}?index=${index}&type=${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid alteration index. Cannot access voice notes.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                      break;
                    case 2:
                      ReusableSnackbar(message: "Coming Soon!").showSnackMessage();
                      break;
                    // context.push(AppRouteName.quickMeasurementAiImagePageRouteName);
                    case 3:
                      ReusableSnackbar(message: "Coming Soon!").showSnackMessage();
                      break;
                    case 4:
                      // Add safety check before navigation
                      if (type == 'product') {
                        final orderProductList = QuickOrderFormState().order.value.orderProduct;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderProductList != null && parsedIndex >= 0 && parsedIndex < orderProductList.length) {
                          context.push("${AppRouteName.stylistMeasurementReadymadePage}?index=${index}&type=${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid product index. Cannot access readymade measurements.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } else {
                        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                        final parsedIndex = int.tryParse(index) ?? 0;
                        if (orderAlterationList != null && parsedIndex >= 0 && parsedIndex < orderAlterationList.length) {
                          context.push("${AppRouteName.stylistMeasurementReadymadePage}?index=${index}&type=${type}");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid alteration index. Cannot access readymade measurements.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                      break;

                    default:
                      break;
                  }
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: tablet.value ? 180.h : 120.h,
                          width: tablet.value ? 180.w : 120.w,
                          padding: EdgeInsets.all(tablet.value ? 46.w : 28.w),
                          decoration: BoxDecoration(
                            color: AppColor.whiteText,
                            border: Border.all(
                              width: 1.w,
                              color: Color(0xffABABAB),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(20.r)),
                          ),
                          child: quickOrderMeasurementList[gridIndex].image,
                        ),
                        showComplete(gridIndex)
                            ? Positioned(
                                top: 0,
                                right: 0,
                                child: ReusableSvg(
                                  imageName: SvgImages.done,
                                  height: tablet.value ? 24.h : 20.h,
                                  width: tablet.value ? 24.w : 20.w,
                                  fit: BoxFit.contain,
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    ReusableText(
                      text: quickOrderMeasurementList[gridIndex].title,
                      textAlign: TextAlign.center,
                      fontSize: tablet.value ? 17.sp : 15.sp,
                      color: AppColor.black,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
