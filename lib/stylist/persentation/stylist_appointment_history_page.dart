import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/widget/stylist_appointment_card_widget.dart';

class StylistAppointmentHistory extends HookWidget {
  final StylistAssignedAppointments? appointments;
  final StylistState state;
  final bool isLoading;
  const StylistAppointmentHistory({
    this.appointments,
    required this.state,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: isLoading
          ? Center(
              child: ReusableCircularProgress.dotProgressIndicator(),
            )
          : appointments != null && (appointments?.completedAppointments?.length ?? 0) > 0
              ? ListView.separated(
                  shrinkWrap: true,
                  itemCount: appointments?.completedAppointments?.length ?? 0,
                  separatorBuilder: (context, index) => SizedBox(
                    height: 20.h,
                  ),
                  itemBuilder: (context, index) {
                    Appointment item = appointments!.completedAppointments![index];
                    return Column(
                      children: [
                        StylistAppointMentCard(
                          appointMentItem: item,
                          isCurrent: false,
                          isHistory: true,
                        ),
                        if (index == (appointments?.completedAppointments?.length ?? 0) - 1)
                          SizedBox(
                            height: 45.h,
                          )
                      ],
                    );
                  },
                )
              : ReusableText(
                  text: "Appointment History Not found",
                ),
    );
  }
}
