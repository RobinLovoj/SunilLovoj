import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/use_geolocation/use_geo_location.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/persentation/stylist_home_page.dart';

class StylistAppointMentCard extends HookWidget {
  final Appointment appointMentItem;
  final bool isCurrent;
  final bool isHistory;
  const StylistAppointMentCard({
    super.key,
    required this.appointMentItem,
    this.isCurrent = false,
    this.isHistory = false,
  });

  @override
  Widget build(BuildContext context) {
    var currentLocation = useListenable(currentUserLocation);

    var estimatedDistance = useCallback(
      () {
        return GeoLocationInstance().getDistanceBetween(
          currentLocation.value?.latitude ?? 0.0,
          currentLocation.value?.longitude ?? 0.0,
          appointMentItem.location!.coordinates![0],
          appointMentItem.location!.coordinates![1],
        );
      },
      [currentLocation.value?.latitude, currentLocation.value?.longitude],
    );

    return Stack(
      children: [
        HookBuilder(
          builder: (context) {
            return GestureDetector(
              onTap: () {
                if (isHistory) return;
                if (appointMentItem.status == 'reached') {
                  context.push(AppRouteName.stylistMeasurementAppointmentOrder, extra: appointMentItem);
                  return;
                }

                context.push(
                  "${AppRouteName.stylistCustomizeLoctionMapPage}?type=${isCurrent ? 'Current' : 'Upcoming'}",
                  extra: appointMentItem,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 8.r,
                      spreadRadius: 0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: SizedBox(
                  width: double.maxFinite,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 24.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: appointMentItem.addressData?.fullName ??
                                      appointMentItem.customerData?.name ??
                                      'NA',
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                  fontSize: 18.sp,
                                ),
                                SizedBox(
                                  height: 8.h,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.phone,
                                      size: 20.sp,
                                      color: AppColor.pinkButton,
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    ReusableText(
                                      text: appointMentItem.addressData?.mobileNumber ??
                                          appointMentItem.customerData?.mobileNumber ??
                                          'NA',
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xff000000).withValues(alpha: 0.2),
                                ),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ReusableText(
                                        text: DateFormat('MMM').format(DateTime.parse(
                                            appointMentItem.startTime ?? DateTime.now().toIso8601String())),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                        color: AppColor.pinkButton,
                                        fontSize: 16.sp,
                                        textAlign: TextAlign.center,
                                      ),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      ReusableText(
                                        text: DateFormat('dd').format(DateTime.parse(
                                            appointMentItem.startTime ?? DateTime.now().toIso8601String())),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                        color: Colors.black,
                                        fontSize: 16.sp,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                  ReusableText(
                                    text: DateFormat('hh:mm a')
                                        .format(DateTime.parse(
                                                appointMentItem.startTime ?? DateTime.now().toIso8601String())
                                            .toLocal())
                                        .toUpperCase(),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.jost,
                                    color: AppColor.black,
                                    fontSize: 10.sp,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.email_outlined,
                                  size: 20.sp,
                                  color: AppColor.pinkButton,
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text:
                                      appointMentItem.addressData?.email ?? appointMentItem.customerData?.email ?? 'NA',
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 20.sp,
                                  color: AppColor.pinkButton,
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: appointMentItem.addressData?.cityName ?? 'NA',
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        appointMentItem.location != null && (appointMentItem.location?.coordinates?.length ?? 0) > 1
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      spacing: 5.w,
                                      children: [
                                        HookBuilder(builder: (context) {
                                          var _opacityController = useAnimationController(
                                            duration: Duration(milliseconds: 700),
                                            reverseDuration: Duration(milliseconds: 700),
                                            initialValue: 1.0,
                                            lowerBound: 0.2,
                                            upperBound: 1.0,
                                          );
                                          final animationValue = useAnimation(_opacityController);
                                          useEffect(() {
                                            Future.microtask(() {
                                              if (appointMentItem.status == "started" ||
                                                  appointMentItem.status == "reached") {
                                                _opacityController.repeat(reverse: true);
                                              }
                                            });
                                            return () {
                                              if (_opacityController.isAnimating) {
                                                try {
                                                  _opacityController.stop();
                                                } catch (e) {
                                                  debugPrint("Error Stopping Animation $e");
                                                }
                                              }
                                            };
                                          }, const []);
                                          return AnimatedOpacity(
                                            duration: Duration(milliseconds: 700),
                                            opacity: appointMentItem.status == "started" ||
                                                    appointMentItem.status == "reached"
                                                ? animationValue
                                                : 1,
                                            child: Container(
                                              width: 14.w,
                                              height: 14.w,
                                              decoration: BoxDecoration(
                                                color: appointMentItem.status == "reached"
                                                    ? Color.fromRGBO(55, 145, 32, 1)
                                                    : appointMentItem.status == "pending"
                                                        ? Colors.deepOrange
                                                        : appointMentItem.status == "started"
                                                            ? Colors.blue
                                                            : Colors.black,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          );
                                        }),
                                        ReusableText(
                                          text: "${appointMentItem.status ?? 'NA'}".toUpperCase(),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: AppFont.nunito,
                                          color: appointMentItem.status == "reached"
                                              ? Color.fromRGBO(55, 145, 32, 1)
                                              : appointMentItem.status == "pending"
                                                  ? Colors.deepOrange
                                                  : appointMentItem.status == "started"
                                                      ? Colors.blue
                                                      : Colors.black,
                                          fontSize: 14.sp,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ReusableText(
                                      text:
                                          "Distance: ${currentLocation.value == null ? '...' : (estimatedDistance() > 1000 ? '${(estimatedDistance() / 1000).toStringAsFixed(1)} km' : '${estimatedDistance().toStringAsFixed(1)} m')}",
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.jost,
                                      color: Colors.black,
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                ],
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        Positioned(
          left: 6.5.w,
          right: 6.5.w,
          top: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: ReusableText(
                  text: appointMentItem.appointment_number ?? 'AP00001',
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontFamily: AppFont.poppins,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Color(0xff015109),
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: ReusableText(
                  text: (appointMentItem.type ?? 'NA').toTitleCase(),
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                  color: Colors.white,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
