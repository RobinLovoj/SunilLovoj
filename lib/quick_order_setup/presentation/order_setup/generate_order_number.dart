import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class GenerateOrderNumber extends HookWidget {
  const GenerateOrderNumber({Key? key});

  @override
  Widget build(BuildContext context) {
    final _txtController = useTextEditingController(
        text:
            "${context.read<GlobalDataCubit>().storeNumber}/${DateTime.now().year - 2000}-${(DateTime.now().year - 2000) + 1}/001");
    final _isReadOnly = useState<bool>(true);
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Set Order Number",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(vertical: 54.h, horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.maxFinite,
                child: ReusableText(
                  text: "Auto-Generate Sales Order Number",
                  fontSize: tablet.value ? 18.sp : 16.sp,
                  textAlign: TextAlign.center,
                  color: Colors.black,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: ReusableText(
                  text: "Initial Order Number",
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  color: Colors.black,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                ),
                child: ReusableTextField(
                  textFormFiledHeight: tablet.value ? 62.h : 56.h,
                  controller: _txtController,
                  readOnly: _isReadOnly.value,
                  boderRadius: 15.w,
                  borderWidth: 1.w,
                  textStyle: TextStyle(
                    color: Colors.black,
                    fontFamily: AppFont.poppins,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  enableBorderColor: Color(0xffe8e6ea),
                  disabledBorderColor: Color(0xffe8e6ea),
                  focusedBorderColor: AppColor.pinkButton,
                  suffixIcon: InkWell(
                    onTap: () {
                      _isReadOnly.value = !_isReadOnly.value;
                    },
                    child: Icon(
                      _isReadOnly.value ? Icons.border_color_outlined : Icons.check,
                      color: AppColor.pinkButton,
                      size: 24.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Center(
                child: ReusableButton(
                  width: tablet.value ? 192.w : 120.w,
                  loadingColorRightDot: AppColor.white,
                  loadingColorLeftDot: AppColor.white,
                  onPressed: () {},
                  text: "Save",
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
