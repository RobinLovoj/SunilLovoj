// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

import '../app/aap_widgets/reusable_button/reusable_button.dart';
import '../app/aap_widgets/reusable_image/reusable_svg.dart';
import '../app/aap_widgets/reusable_text/reusable_text.dart';
import '../app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import '../app/app_bar/reusable_appbar.dart';
import '../app/app_color/app_color.dart';
import '../app/app_svg_images/svg_images.dart';

class AddAppointment extends StatefulWidget {
  final String? selectedDate;

  final bool isRequired;
  final ValueChanged<String> onDateSelected;
  const AddAppointment({
    super.key,
    this.selectedDate,
    this.isRequired = true,
    required this.onDateSelected,
  });

  @override
  State<AddAppointment> createState() => _AddAppointmentState();
}

class _AddAppointmentState extends State<AddAppointment> {
  TextEditingController phoneNumber = TextEditingController();
  late String selectedDateString = "";

  @override
  void initState() {
    super.initState();
    selectedDateString = widget.selectedDate ?? 'Select Appointment Date';
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate != null ? DateFormat("yyyy-MM-dd hh:mm:ss").parse(widget.selectedDate!) : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String pickedDateString = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        selectedDateString = pickedDateString;
        widget.onDateSelected(selectedDateString);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
          title: ReusableText(
            fontFamily: AppFont.poppins,
            text: 'Appointment',
            fontSize: ScreenUtil().setSp(18),
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          ),
          leading: ReusablebackButton()),
      body: SingleChildScrollView(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24), vertical: ScreenUtil().setHeight(20)),
        child: HookBuilder(builder: (context) {
          var _timeSlot = useState<String>('');
          var _appointmentType = useState('');
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableTextField(
                isLabelExcluded: true,
                excludedLabelText: 'Customer Name',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'Customer Name',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {},
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(height: 58.h, child: SizedBox.shrink()),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Phone Number',
                  excludedLabelStyle: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                  ),
                  boderRadius: 15.w,
                  keyboard: TextInputType.emailAddress,
                  hintText: 'Phone Number',
                  onChanged: (text) {},
                  onFieldSubmitted: (p0) {},
                  inputType: TextInputType.number,
                  validationType: TextFormFieldInputValidationType.MobileNumber,
                  focusedBorderColor: AppColor.pinkButton,
                  color: Color(0xffe8e6ea),
                  enableBorderColor: Color(0xffe8e6ea),
                  hintColor: Color(0xff8C8C8C),
                  borderWidth: 1.w,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      )),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(height: 58.h, child: SizedBox.shrink()),
                  )),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Email',
                  excludedLabelStyle: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                  ),
                  boderRadius: 15.w,
                  keyboard: TextInputType.emailAddress,
                  hintText: 'Email Address',
                  onChanged: (text) {},
                  onFieldSubmitted: (p0) {},
                  inputType: TextInputType.emailAddress,
                  focusedBorderColor: AppColor.pinkButton,
                  color: Color(0xffe8e6ea),
                  enableBorderColor: Color(0xffe8e6ea),
                  hintColor: Color(0xff8C8C8C),
                  borderWidth: 1.w,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      )),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(height: 58.h, child: SizedBox.shrink()),
                  )),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                isLabelExcluded: true,
                excludedLabelText: 'Full Address',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'Address',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {},
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(height: 58.h, child: SizedBox.shrink()),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                isLabelExcluded: true,
                excludedLabelText: 'Select Appointment Date',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: selectedDateString != 'Select Appointment Date' ? selectedDateString : 'Select Appointment Date',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {},
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: InkWell(
                    onTap: () => _selectDate(context),
                    child: Container(height: 58.h, child: ReusableSvg(imageName: SvgImages.calender)),
                  ),
                ),
              ),
              ReusableText(
                text: 'Choose Time Slot',
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
                fontFamily: AppFont.poppins,
              ),
              SizedBox(
                height: 10.h,
              ),
              PopOverDropDown(
                height: 58.h,
                itemHeight: 54.h,
                itemMenuWidth: 340.w,
                hintText: 'Select Time Slot',
                hintTextStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff747474),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                items: <String>[
                  '9:00-10:00 AM',
                  '10:00-11:00 AM',
                  '11:00-12:00 AM',
                  '12:00-13:00 PM',
                  '13:00-14:00 PM',
                  '14:00-15:00 PM',
                  '15:00-16:00 PM',
                  '16:00-17:00 PM',
                  '17:00-18:00 PM',
                  '18:00-19:00 PM',
                  '19:00-20:00 PM',
                  '20:00-21:00 PM',
                  '21:00-22:00 PM',
                ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                selectedColor: AppColor.pinkButton,
                selectedTextColor: Colors.white,
                value: _timeSlot.value,
                onChange: (value) {
                  _timeSlot.value = value;
                  _timeSlot.notifyListeners();
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: 'Appointment Type',
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
                fontFamily: AppFont.poppins,
              ),
              SizedBox(
                height: 10.h,
              ),
              PopOverDropDown(
                height: 58.h,
                itemHeight: 54.h,
                itemMenuWidth: 340.w,
                hintText: 'Select Appointment Type',
                hintTextStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff747474),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                items: <String>[
                  'Online',
                  'In Store',
                  'Customer Location',
                ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                selectedColor: AppColor.pinkButton,
                selectedTextColor: Colors.white,
                value: _appointmentType.value,
                onChange: (value) {
                  _appointmentType.value = value;
                  _appointmentType.notifyListeners();
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                maxLine: 5,
                isLabelExcluded: true,
                excludedLabelText: 'Description',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'Type Description',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {},
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(height: 58.h, child: SizedBox.shrink()),
                ),
              ),
              SizedBox(height: 15.h),
              Align(
                alignment: Alignment.center,
                child: ReusableButton(
                  isBoxDecoration: true,
                     loadingColorLeftDot: AppColor.white,
                  loadingColorRightDot: AppColor.white,
                  onPressed: () {},
                  text: 'Save',
                  textColor: AppColor.whiteText,
                  fontSize: ScreenUtil().setSp(16),
                  fontWeight: FontWeight.w700,
                  fontFamily: AppFont.poppins,
                ),
              )
            ],
          );
        }),
      )),
    );
  }
}
