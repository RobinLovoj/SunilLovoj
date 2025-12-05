import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/persentation/stylist_home_page.dart';
import 'package:lovoj/stylist/widget/cancel_edit_popup.dart';
import 'package:maps_launcher/maps_launcher.dart';

class StylistMapBottomCardWidget extends HookWidget {
  final Appointment item;
  final bool isCurrent;
  const StylistMapBottomCardWidget({
    super.key,
    required this.item,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    var buttonToggle = useState<bool>(false);
    var isAnyActive = useState<bool>(false);
    var activeId = useListenable(activeOrder);
    var isLoading = useState<bool>(false);

    useEffect(() {
      Future.microtask(() async {
        if (item.status == 'started') {
          buttonToggle.value = true;
        }
        if (activeId.value != null && activeId.value!.isNotEmpty) {
          isAnyActive.value = true;
        }
      });
      return null;
    }, [activeId.value]);
    return BlocConsumer<StylistBloc, StylistState>(
      listener: (context, state) async {
        isLoading.value = false;
        if (state is StylistAppointemntJourneyStartedState) {
          buttonToggle.value = true;
          activeId.value = item.id;
          activeId.notifyListeners();
          BlocProvider.of<StylistBloc>(context).add(StylistAppointmentListEvent());
        }
        if (state is StylistAppointemntJourneyEndedState) {
          context.replace(AppRouteName.stylistMeasurementAppointmentOrder, extra: item);
          BlocProvider.of<StylistBloc>(context).add(StylistAppointmentListEvent());
        }
      },
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.only(
            left: 12.w,
            right: 12.w,
            top: 12.h,
            bottom: 20.h,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColor.white,
          ),
          alignment: Alignment.bottomCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40.w,
                height: 2.5.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              ReusableText(
                text: 'Customize Appointment',
                fontFamily: AppFont.poppins,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width - 32.w,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ReusableText(
                          text: item.addressData?.fullName ?? item.customerData?.name ?? 'NA',
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                          color: Colors.black,
                          fontSize: 18.sp,
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: 12.h,
                            right: 10.w,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xff000000).withValues(alpha: 0.2),
                            ),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  ReusableText(
                                    text: DateFormat('MMM')
                                        .format(DateTime.parse(item.startTime ?? DateTime.now().toIso8601String())),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.poppins,
                                    color: AppColor.pinkButton,
                                    fontSize: 16.sp,
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  ReusableText(
                                    text: DateFormat('dd')
                                        .format(DateTime.parse(item.startTime ?? DateTime.now().toIso8601String())),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.poppins,
                                    color: Colors.black,
                                    fontSize: 16.sp,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                              ReusableText(
                                text: DateFormat('hh:mm a')
                                    .format(
                                        DateTime.parse(item.startTime ?? DateTime.now().toIso8601String()).toLocal())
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
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 20.sp,
                          color: AppColor.pinkButton,
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        ReusableText(
                          text: item.addressData?.mobileNumber ?? item.customerData?.mobileNumber ?? 'NA',
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                          color: Colors.black,
                          fontSize: 16.sp,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.mail_outline,
                              size: 20.sp,
                              color: AppColor.pinkButton,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            ReusableText(
                              text: item.addressData?.email ?? item.customerData?.email ?? 'NA',
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: Colors.black,
                              fontSize: 16.sp,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 20.sp,
                              color: AppColor.pinkButton,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            ReusableText(
                              text: item.addressData?.cityName ?? 'NA',
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: Colors.black,
                              fontSize: 16.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.map_outlined,
                          size: 20.sp,
                          color: AppColor.pinkButton,
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        SizedBox(
                          width: 275.w,
                          child: ReusableText(
                            text: item.addressData?.address1 ?? 'NA',
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                            fontSize: 16.sp,
                            maxLines: 6,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    ReusableButton(
                      hight: 47.h,
                      width: 329.w,
                      onPressed: () async {
                        if (buttonToggle.value) {
                          String? otp = await verifyAppointmentPop(
                            context,
                          );
                          if (otp != null) {
                            BlocProvider.of<StylistBloc>(context)
                                .add(StylistAppointmentEndJourneyEvent(appointmentId: item.id ?? '', otp: otp));
                          }
                        } else {
                          String? reason = await cancelEditPop(context);
                          if (reason != null) {
                            ReusableSnackbar(message: "Coming Soon").showSnackMessage();
                          }
                        }
                      },
                      text: buttonToggle.value ? "Reached at Location" : "Cancel Or Edit",
                      textColor: AppColor.white,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      spreadRadius: 1.r,
                      isBoxDecoration: true,
                      buttonBackgroundColor: buttonToggle.value ? Colors.green : AppColor.black,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableButton(
                      hight: 47.h,
                      width: 329.w,
                      isLoading: isLoading.value,
                      onPressed: () {
                        if (!isCurrent) {
                          ReusableSnackbar(
                                  message:
                                      'This Appointment is Scheduled for ${DateFormat('MMM').format(DateTime.parse(item.startTime ?? DateTime.now().toIso8601String()))} ${DateFormat('dd').format(DateTime.parse(item.startTime ?? DateTime.now().toIso8601String()))}')
                              .showSnackMessage();
                          return;
                        }
                        if (isAnyActive.value) {
                          if (activeId.value == item.id) {
                            debugPrint("Open map");
                            if (item.location != null && item.location!.coordinates != null) {
                              MapsLauncher.launchCoordinates(
                                  item.location!.coordinates![0], item.location!.coordinates![1]);
                            } else {
                              MapsLauncher.launchQuery(item.addressData?.address1 ?? '');
                            }
                          } else {
                            ReusableSnackbar(message: 'You are already on Your way to a Location').showSnackMessage();
                          }
                          return;
                        }
                        if (!buttonToggle.value) {
                          isLoading.value = true;
                          BlocProvider.of<StylistBloc>(context).add(
                            StylistAppointmentStartJourneyEvent(appointmentId: item.id ?? 'NA'),
                          );
                        }
                      },
                      text: buttonToggle.value ? "Open on Map" : "Start Journey",
                      textColor: AppColor.white,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      spreadRadius: 1.r,
                      isBoxDecoration: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
