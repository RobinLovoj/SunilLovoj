import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';

List<String> postions = [
  'Left Chest',
  'Right Chest',
  'Left Cuff',
  'Right Cuff',
  'Left Sleeve',
  'Right Sleeve',
  'Front Middle',
  'Back of Neck',
  'Shirt Back'
];

List<String> fonts = [
  AppFont.jost,
  AppFont.kalam,
  AppFont.jollyLodger,
  AppFont.knewave,
];

class StylistContrastDetailsPage extends HookWidget {
  StylistContrastDetailsPage({
    required this.index,
  });
  final String index;

  @override
  Widget build(BuildContext context) {
    var orderProduct = useState<OrderProduct?>(null);
    useEffect(() {
      orderProduct.value = QuickOrderFormState().order.value.orderProduct![int.parse(index)];
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Contrast',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    (orderProduct.value != null && (orderProduct.value!.appointmentContrast?.length ?? 0) > 0)
                        ? ListView.separated(
                            itemBuilder: (context, index) {
                              ApointmentContrast item = orderProduct.value!.appointmentContrast![index];
                              return Container(
                                width: double.maxFinite,
                                margin: EdgeInsets.all(4.w),
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                decoration: BoxDecoration(
                                  color: AppColor.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    width: 1.w,
                                    color: AppColor.greyText.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 10.h,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ReusableText(
                                          text: "${item.name}" +
                                              (item.contrastType != null &&
                                                      item.contrastType == 'Style Contrast' &&
                                                      item.type != null
                                                  ? " (${item.type})"
                                                  : ""),
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        ShrinkButton(
                                          child: Container(
                                            width: 24.w,
                                            height: 24.w,
                                            alignment: Alignment.center,
                                            child: Icon(
                                              Feather.trash,
                                              color: AppColor.pinkButton,
                                              size: 20.sp,
                                            ),
                                          ),
                                          onPressed: () {},
                                        ),
                                      ],
                                    ),
                                    Row(
                                      spacing: 10.w,
                                      children: [
                                        if (item.imageUrl != null)
                                          Container(
                                            decoration: BoxDecoration(
                                              color: AppColor.white,
                                              borderRadius: BorderRadius.circular(6.r),
                                              border: Border.all(
                                                width: 1.w,
                                                color: AppColor.greyText.withValues(alpha: 0.3),
                                              ),
                                            ),
                                            child: ReusableImage(
                                              imageUrl: item.imageUrl,
                                              reusableImageType: ReusableImageType.Network,
                                              width: 120.w,
                                              height: 120.w,
                                              boxFit: BoxFit.contain,
                                            ),
                                          ),
                                        if (item.contrastType != null &&
                                            item.contrastType != 'Style Contrast' &&
                                            item.type != null)
                                          ReusableText(text: item.type),
                                        if (item.fabricImageUrl != null)
                                          Container(
                                            decoration: BoxDecoration(
                                              color: AppColor.white,
                                              borderRadius: BorderRadius.circular(6.r),
                                              border: Border.all(
                                                width: 1.w,
                                                color: AppColor.greyText.withValues(alpha: 0.3),
                                              ),
                                            ),
                                            child: ReusableImage(
                                              imageUrl: item.fabricImageUrl,
                                              reusableImageType: ReusableImageType.Network,
                                              width: 120.w,
                                              height: 120.w,
                                              boxFit: BoxFit.fill,
                                            ),
                                          ),
                                        if (item.name == 'Button Holes' && item.colorCode != null)
                                          Container(
                                            height: 60.w,
                                            width: 80.w,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Container(
                                                  height: 48.w,
                                                  width: 80.w,
                                                  alignment: Alignment.center,
                                                  child: Container(
                                                    height: 13.h,
                                                    width: double.maxFinite,
                                                    decoration: BoxDecoration(
                                                      color: Color(
                                                          int.parse(item.colorCode.toString().replaceAll("#", "0xff"))),
                                                      borderRadius: BorderRadius.circular(
                                                        16.r,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: 60.w,
                                                  height: 2.5.h,
                                                  color: AppColor.white,
                                                ),
                                                Container(
                                                  height: 55.w,
                                                  width: 55.w,
                                                  alignment: Alignment.center,
                                                  child: Container(
                                                    width: 42.w,
                                                    height: 42.w,
                                                    alignment: Alignment.center,
                                                    child: _buildButton(
                                                      Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => SizedBox(
                              height: 10.h,
                            ),
                            itemCount: orderProduct.value!.appointmentContrast!.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                          )
                        : Text("No Contrast for This Product"),
                    SizedBox(
                      height: 40.h,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildButton(Color colr) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              width: 6.w,
              color: Colors.black,
            ),
            borderRadius: BorderRadius.circular(
              100.r,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5.h,
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 42.w,
          height: 42.w,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                width: 3.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(10.w),
          width: 42.w,
          height: 42.w,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                width: 3.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
