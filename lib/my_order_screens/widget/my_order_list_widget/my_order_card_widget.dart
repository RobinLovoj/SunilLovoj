import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/dotted_border/dotted_border_shape.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/avatar_glow/avatar_glow.dart';
import 'package:lovoj/my_order_screens/model/my_order_all_orders_response.dart';

class MyOrderCardWidget extends HookWidget {
  final MyOrderB2B item;
  final String detailsType; // 'b2b' or 'b2c'
  const MyOrderCardWidget({super.key, required this.item, this.detailsType = 'b2b'});

  @override
  Widget build(BuildContext context) {
    // Calculate progress to check if 100% delivered
    final progress = useMemoized(() {
      final qos = item.quickOrderStatus;
      if (qos == null) return 0;
      const stepOrder = [
        'Order',
        'Cutter',
        'Dyeing',
        'Master',
        'Embroidery', 
        'Stitching',
        'Trims',
        'QC',
        'Delivery',
      ];
      int highest = -1;
      bool anyCompleted(List<dynamic>? list) {
        if (list == null) return false;
        for (final e in list) {
          try {
            final m = e as dynamic;
            if ((m.status?.toString() ?? '').toLowerCase() == 'completed') return true;
          } catch (_) {}
        }
        return false;
      }
      if (anyCompleted(qos.deliveryStatus)) {
        highest = stepOrder.indexOf('Delivery');
      } else if (anyCompleted(qos.qcStatus)) {
        highest = stepOrder.indexOf('QC');
      } else {
        final aligned = (qos.aligned ?? []).firstWhere(
          (a) => (a.alignedStatus == true),
          orElse: () => Aligned(alignedStatus: false),
        );
        final at = (aligned.alignedTo ?? '').toLowerCase();
        String? label;
        if (at.contains('cutt')) label = 'Cutter';
        else if (at.contains('help')) label = 'Dyeing';
        else if (at.contains('master')) label = 'Master';
        else if (at.contains('embro')) label = 'Embroidery';
        else if (at.contains('stitch')) label = 'Stitching';
        else if (at.contains('trim')) label = 'Trims';
        else if (at.contains('qc')) label = 'QC';
        else if (at.contains('deliv')) label = 'Delivery';
        if (label != null) highest = stepOrder.indexOf(label);
      }
      int pct = (((highest + 1) / stepOrder.length) * 100).round();
      final serverPct = qos.percentage ?? 0;
      if (serverPct > pct) pct = serverPct;
      if (pct < 0) pct = 0;
      if (pct > 100) pct = 100;
      return pct;
    }, [item.quickOrderStatus]);

    var backgroundColor = useCallback(() {
      // If progress is 100%, show green background
      if (progress >= 100) return Color(0xff008013);
      
      if (item.quickOrderStatus == null) return Color(0xfff1f1f1);
      if (item.quickOrderStatus?.status == false) return Color(0xfff1f1f1);
      final s = (item.quickOrderStatus!.orderStatus ?? '').toLowerCase();
      if (detailsType == 'b2c') {
        if (s.contains('deliver') || s.contains('complete')) return Color(0xff008013);
        if (s.contains('qc')) return AppColor.pinkButton;
        if (s.contains('ready') || s.contains('pack')) return Color(0xffFFAB07);
        if (s.contains('process') || s.contains('progress') || s.contains('accept') || s.contains('assign')) {
          return Color(0xff0274F8);
        }
        if (s.contains('cancel') || s.contains('reject') || s.contains('dispute')) return Color(0xff313131);
        return Color(0xfff1f1f1);
      }
      switch (s) {
        case 'inprogress':
          return Color(0xff0274F8);
        case 'g-progress':
          return Color(0xff0274F8);
        case 'f-progress':
          return Color(0xffFFAB07);
        case 'qc-done':
          return AppColor.pinkButton;
        case 'delivered':
          return Color(0xff008013);
        case 'disputed':
          return Color(0xff313131);
        default:
          return Color(0xfff1f1f1);
      }
    }, [item.quickOrderStatus?.orderStatus, detailsType, progress]);

    var textColor = useCallback(() {
      if (item.quickOrderStatus == null) return AppColor.black;
      if (item.quickOrderStatus?.status == false) return AppColor.black;
      return AppColor.white;
    }, [item.quickOrderStatus?.orderStatus]);

    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Material(
        color: backgroundColor.call(),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(
            width: 1.w,
            color: Color(0xffd9d9d9),
          ),
        ),
        child: InkWell(
          onTap: () {
            final qp = detailsType.isNotEmpty ? '?type=$detailsType' : '';
            context.push('${AppRouteName.myOrderDetailsPage}/${item.id}$qp');
          },
          borderRadius: BorderRadius.circular(16.r),
          child: Column(
            children: [
              _CardHeader(
                orderId: item.quickOrderStatus?.orderNumber ?? 'N/A',
                productsCount: item.totalProducts ?? 0,
                customerEmail: item.customerData?.firstOrNull?.email ?? 'N/A',
                customerName: item.customerData?.firstOrNull?.customerName ?? 'N/A',
                customerPhone: item.customerData?.firstOrNull?.phoneNumber ?? 'N/A',
                textColor: textColor.call(),
              ),
              _DottedBorderBottom(
                orderStatus: item.quickOrderStatus?.orderStatus ?? '',
                deliveryDate: item.quickOrderStatus?.deliveryDate ?? '',
                orderDate: item.createdAt ?? '',
                progress: progress,
                isUrgent: item.quickOrderStatus?.urgentOrder ?? false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardHeader extends HookWidget {
  final String orderId;
  final int productsCount;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final Color textColor;
  const _CardHeader({
    required this.orderId,
    required this.productsCount,
    required this.customerEmail,
    required this.customerName,
    required this.customerPhone,
    required this.textColor,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 10.w,
        right: 10.w,
        top: 13.h,
        bottom: 10.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                flex: 6,
                child: ReusableText(
                  text: "Order ID : $orderId",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              Flexible(
                flex: 4,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ReusableText(
                      text: "$productsCount X ",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                    ReusableSvg(
                      imageName: textColor == Colors.white ? SvgImages.solar_bag_white : SvgImages.solar_bag,
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(
                      width: 16.w,
                    ),
                    Icon(
                      MaterialIcons.keyboard_arrow_right,
                      size: 24.sp,
                      color: textColor,
                    )
                  ],
                ),
              )
            ],
          ),
          ReusableText(
            text: "$customerName",
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                flex: 8,
                child: ReusableText(
                  text: "$customerEmail",
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              Flexible(
                flex: 6,
                child: ReusableText(
                  text: "$customerPhone",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _DottedBorderBottom extends HookWidget {
  final String orderStatus;
  final int progress;
  final String deliveryDate;
  final String orderDate;
  final bool isUrgent;
  const _DottedBorderBottom({
    required this.deliveryDate,
    required this.orderDate,
    required this.progress,
    required this.orderStatus,
    this.isUrgent = false,
  });
  @override
  Widget build(BuildContext context) {
    bool isPast24hrs() {
      if (orderDate.isEmpty) return false;
      final deliveryTime = DateTime.parse(orderDate);
      final currentTime = DateTime.now();
      return currentTime.difference(deliveryTime) > Duration(hours: 24);
    }

    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.all(2.w),
      decoration: ShapeDecoration(
        color: AppColor.white,
        shape: DottedBorderShape(
            dotSpacing: 2.w,
            dotShape: BorderDotShape.square,
            dotSize: 2.w,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(14.r),
              bottomRight: Radius.circular(14.r),
              topLeft: Radius.circular(1.r),
              topRight: Radius.circular(1.r),
            ),
            color: Color(0xffe3e3e3)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 8.w,
        vertical: 10.h,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                flex: 6,
                child: ReusableText(
                  text: "Status: ${progress >= 100 ? 'Delivered' : orderStatus} ($progress%)",
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Flexible(
                flex: 6,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    isPast24hrs()
                        ? AvatarGlow(
                            animate: true,
                            glowCount: 2,
                            glowRadiusFactor: 0.4,
                            glowColor: Color(0xffff0707),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white,
                              ),
                              child: ReusableImage(
                                assetsImageName: PngImages.moon_clock,
                                width: 24.w,
                                height: 24.w,
                                boxFit: BoxFit.fill,
                              ),
                            ),
                          )
                        : isUrgent
                            ? AvatarGlow(
                                glowColor: Color(0xffff0707),
                                glowCount: 2,
                                glowRadiusFactor: 0.4,
                                animate: true,
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColor.white,
                                  ),
                                  child: Icon(
                                    Ionicons.time_outline,
                                    size: 24.sp,
                                    color: Color(0xffff0707),
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                    SizedBox(
                      width: 8.w,
                    ),
                    ReusableText(
                      text: deliveryDate.isNotEmpty
                          ? "${DateFormat('dd-MM-yyyy').format(DateTime.parse(deliveryDate))}"
                          : "",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: 6.h,
          ),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(100.r),
            child: Container(
              height: 6.h,
              width: double.maxFinite,
              color: Color(0xffd6d6d6),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: double.parse((progress / 100).toString()),
                child: Container(
                  decoration: BoxDecoration(
                    color: progress >= 100 
                        ? Color(0xff74bb44) // Green color when 100%
                        : null,
                    gradient: progress < 100
                        ? LinearGradient(
                            colors: [Color(0xff6505b4), Color(0xffcd1d96)],
                          )
                        : null,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
