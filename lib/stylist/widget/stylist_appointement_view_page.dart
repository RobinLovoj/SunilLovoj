
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/widget/stylist_appointment_card_widget.dart';

class StylistAppointMentView extends HookWidget {
  final LovojSocket socket;
  final StylistAssignedAppointments? appointments;
  final StylistState state;
  final bool isLoading;
  final Function(Appointment appointment) onSocketStream;
  const StylistAppointMentView({
    super.key,
    required this.socket,
    required this.appointments,
    required this.state,
    required this.onSocketStream,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    var isUpcoming = useState<bool>(false);
    var appointmentStream = useStream(socket.listen('appointment-update'));

    useEffect(() {
      Future.microtask(() {
        if (appointments != null &&
            (appointments!.currentAppointments?.length ?? 0) == 0 &&
            (appointments!.futureAppointments?.length ?? 0) > 0) {
          debugPrint("Future Appointment Found but current is null");
          isUpcoming.value = true;
          isUpcoming.notifyListeners();
        }
      });
      return null;
    }, [appointments]);

    useEffect(() {
      Future.microtask(() {
        debugPrint("Appointement Stream ${appointmentStream.data}");
        if (appointmentStream.data != null) {
          Appointment res = Appointment.fromJson(appointmentStream.data);
          onSocketStream(res);
        }
      });
      return null;
    }, [appointmentStream]);

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.maxFinite,
            height: 48.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  spreadRadius: 0,
                  blurRadius: 4,
                  color: Color(0xff333333).withValues(alpha: 0.3),
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        isUpcoming.value = false;
                      },
                      child: Container(
                        width: MediaQuery.sizeOf(context).width / 2,
                        height: 46.h,
                        color: Colors.white,
                        child: Center(
                          child: ReusableText(
                            text: "Today's",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        isUpcoming.value = true;
                      },
                      child: Container(
                        width: MediaQuery.sizeOf(context).width / 2,
                        height: 46.h,
                        color: Colors.white,
                        child: Center(
                          child: ReusableText(
                            text: "Up-Coming",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                AnimatedAlign(
                  duration: Duration(milliseconds: 700),
                  alignment: !isUpcoming.value ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    width: MediaQuery.sizeOf(context).width / 2,
                    height: 2.h,
                    color: AppColor.pinkButton,
                  ),
                )
              ],
            ),
          ),
          IndexedStack(
            index: isUpcoming.value ? 1 : 0,
            children: [
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isLoading
                        ? Center(
                            child: ReusableCircularProgress.dotProgressIndicator(),
                          )
                        : appointments != null && (appointments?.currentAppointments?.length ?? 0) > 0
                            ? ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: appointments?.currentAppointments?.length ?? 0,
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 20.h,
                                ),
                                itemBuilder: (context, index) {
                                  Appointment item = appointments!.currentAppointments![index];
                                  return Column(
                                    children: [
                                      StylistAppointMentCard(
                                        appointMentItem: item,
                                        isCurrent: true,
                                      ),
                                      if (index == (appointments?.currentAppointments?.length ?? 0) - 1)
                                        SizedBox(height: 45.h)
                                    ],
                                  );
                                },
                              )
                            : ReusableText(
                                text: "No Appointment Assigned to you for Today",
                              ),
                    SizedBox(
                      height: 40.h,
                    ),
                  ],
                ),
              ),
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isLoading
                        ? Center(
                            child: ReusableCircularProgress.dotProgressIndicator(),
                          )
                        : appointments != null && (appointments?.futureAppointments?.length ?? 0) > 0
                            ? ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: appointments?.futureAppointments?.length ?? 0,
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 20.h,
                                ),
                                itemBuilder: (context, index) {
                                  Appointment item = appointments!.futureAppointments![index];
                                  return Column(
                                    children: [
                                      StylistAppointMentCard(
                                        appointMentItem: item,
                                      ),
                                      if (index == (appointments?.futureAppointments?.length ?? 0) - 1)
                                        SizedBox(height: 45.h)
                                    ],
                                  );
                                },
                              )
                            : ReusableText(
                                text: "No Appointment Assigned to You",
                              ),
                    SizedBox(
                      height: 40.h,
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
