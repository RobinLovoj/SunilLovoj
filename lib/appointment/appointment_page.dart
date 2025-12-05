import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
// import 'package:lovoj/app/app_responsive/custom_responsive.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

// import 'package:flutter_screenutil/flutter_screenutil.dart';;

import '../app/aap_widgets/reusable_text/reusable_text.dart';
import '../app/app_color/app_color.dart';
import '../app/app_font/app_font.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  int expandedIndex = -1;
// appointment details gh
  List<AppointmentModelUi> appointmentData = [
    AppointmentModelUi(
        id: '76820',
        date: '09-07-2021',
        email: 'bijay@gmail.com',
        time: '12 AM',
        name: 'Bijay Sahoo',
        phoneNumber: '9876786545',
        status: 'Convert to Quick Order',
        sNo: '01'),
    AppointmentModelUi(
        id: '76820',
        date: '09-07-2021',
        email: 'piyush@gmail.com',
        name: 'Piyush',
        time: '06 AM',
        phoneNumber: '8872386545',
        status: 'Convert to Quick Order',
        sNo: '02'),
    AppointmentModelUi(
        id: '76820',
        date: '09-07-2021',
        email: 'swati@gmail.com',
        name: 'Swati',
        time: '10 AM',
        phoneNumber: '8992386545',
        status: 'Convert to Quick Order',
        sNo: '03'),
    AppointmentModelUi(
        id: '76820',
        date: '09-07-2021',
        email: 'jyoti@gmail.com',
        name: 'Jyoti',
        time: '09 AM',
        phoneNumber: '88723286545',
        status: 'Convert to Quick Order',
        sNo: '04'),
    AppointmentModelUi(
        id: '76820',
        date: '09-07-2021',
        email: 'ram@gmail.com',
        name: 'Ram',
        time: '11 AM',
        phoneNumber: '8872386545',
        status: 'Convert to Quick Order',
        sNo: '05'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: Alignment.center,
            child: ReusableButton(
              isBoxDecoration: true,
              loadingColorLeftDot: AppColor.white,
              loadingColorRightDot: AppColor.white,
              onPressed: () {
                GoRouter.maybeOf(context)!.push(AppRouteName.addAppointmentPageRouteName);
              },
              text: 'Add Appointment',
              textColor: AppColor.whiteText,
              fontSize: ScreenUtil().setSp(16),
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
            ),
          ),
          SizedBox(
            height: ScreenUtil().setHeight(30),
          ),
          ReusableSearchBox(searchHint: 'Search by Name'),
          SizedBox(
            height: 10.h,
          ),
          Expanded(
            flex: 8,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              shrinkWrap: true,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: ScreenUtil().setHeight(20));
              },
              itemCount: appointmentData.length,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  width: double.maxFinite,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: ScreenUtil().setHeight(138),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.only(topLeft: Radius.circular(15), bottomLeft: Radius.circular(15)),
                            color: AppColor.black,
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: ReusableText(
                              textAlign: TextAlign.center,
                              fontFamily: AppFont.poppins,
                              text: '${appointmentData[index].sNo}',
                              fontSize: ScreenUtil().setSp(18),
                              fontWeight: FontWeight.w500,
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   width: 10.w,
                      // ),
                      Expanded(
                        flex: 9,
                        child: Container(
                          width: double.maxFinite,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          height: ScreenUtil().setHeight(140),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.only(topRight: Radius.circular(15), bottomRight: Radius.circular(15)),
                            color: Color(0xffF6F6F9),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: ScreenUtil().setHeight(10),
                                        ),
                                        child: ReusableText(
                                            text: "Appointment Id: ${appointmentData[index].id}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black87),
                                      ),
                                      SizedBox(
                                        height: ScreenUtil().setHeight(1),
                                      ),
                                      ReusableText(
                                        text: appointmentData[index].name,
                                        fontFamily: AppFont.poppins,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: ScreenUtil().setWidth(15),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5),
                                        width: ScreenUtil().setWidth(122),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10), color: Color(0xff009F10)),
                                        child: ReusableText(
                                            textAlign: TextAlign.center,
                                            text: appointmentData[index].status,
                                            color: Colors.white,
                                            fontSize: 10.sp,
                                            overflow: TextOverflow.visible,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              ReusableSeperator(
                                dashWidth: 2.5.w,
                                color: Color(0xffCBCBCB),
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(2)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      onTap: () {},
                                      child: Icon(
                                        Icons.email,
                                        color: Color(0xffF603D0),
                                        size: 20,
                                      ),
                                    ),
                                    Text(
                                      appointmentData[index].email ?? '',
                                      style: TextStyle(
                                          fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.black87),
                                    ),

                                    SizedBox(
                                      width: ScreenUtil().setWidth(25),
                                    ),

                                    /// Deliverd status
                                    InkWell(
                                      onTap: () {},
                                      child: Icon(
                                        Icons.call,
                                        color: Color(0xffF603D0),
                                        size: 20,
                                      ),
                                    ),
                                    Text(
                                      appointmentData[index].phoneNumber ?? '',
                                      style: TextStyle(
                                          fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AppointmentModelUi {
  String? name;
  String? id;
  String? email;
  String? phoneNumber;
  String? time;
  String? date;
  String? status;
  String? sNo;
  AppointmentModelUi({this.name, this.id, this.email, this.phoneNumber, this.time, this.date, this.status, this.sNo});
}
