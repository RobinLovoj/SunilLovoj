
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/customer/model/customer_list_model.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';

class CustomerCard extends HookWidget with ValidationMixin {
  final Customer customer;
  final int index;
  final bool allSelected;
  const CustomerCard({
    required this.customer,
    required this.index,
    required this.allSelected,
  });

  @override
  Widget build(BuildContext context) {
    var _isExpanded = useState<bool>(false);
    var _isSelected = useState<bool>(allSelected);

    var _userAvtar = useCallback((String name) {
      var temp = name.split(" ");
      if (temp.where((e) => e.trim().isNotEmpty).length > 1) {
        return "${temp[0][0]}${temp[1][0]}";
      } else if (temp.where((e) => e.trim().isNotEmpty).length > 0) {
        return "${temp[0][0]}${temp[0][temp.length - 1]}";
      } else {
        return "GU";
      }
    });
    useEffect(() {
      _isSelected.value = allSelected;
      return () {};
    }, [allSelected]);
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        onExpansionChanged: (value) {
          _isExpanded.value = !_isExpanded.value;
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.circular(
            10.r,
          ),
          side: BorderSide(color: Color(0xffF1F1F1), width: 1.w),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.circular(
            10.r,
          ),
          side: BorderSide(color: Color(0xffF1F1F1), width: 1.w),
        ),
        leading: SizedBox(
          width: 260.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 14.w,
                    height: 14.h,
                    child: Transform.scale(
                      scale: 0.8,
                      child: Checkbox(
                        value: _isSelected.value,
                        activeColor: AppColor.pinkButton,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6.w),
                        ),
                        side: BorderSide(
                          width: 0.7.w,
                          color: AppColor.pinkButton,
                        ),
                        onChanged: (value) {
                          _isSelected.value = !_isSelected.value;
                          _isSelected.notifyListeners();
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  customer.customerFront == null
                      ? Container(
                          decoration: BoxDecoration(
                            color: AppColor.pinkButton.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          alignment: Alignment.center,
                          width: 45.w,
                          height: 45.h,
                          child: ReusableText(
                            textAlign: TextAlign.center,
                            text: _userAvtar(customer.customerName ?? 'GU').toUpperCase(),
                            color: AppColor.white,
                            fontFamily: AppFont.poppins,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      : ReusableImage(
                          reusableImageType: ReusableImageType.Network,
                          imageUrl: customer.customerFront,
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                          height: 45.h,
                          width: 45.w,
                          boxFit: BoxFit.cover,
                        ),
                ],
              ),
              SizedBox(
                width: 10.w,
              ),
              SizedBox(
                width: 185.w,
                child: ReusableText(
                  text: customer.customerName.toString().toTitleCase(),
                  maxLines: 2,
                  color: Color(0xFF000000),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.poppins,
                ),
              ),
            ],
          ),
        ),
        tilePadding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
        title: Text(''),
        trailing: AnimatedBuilder(
          animation: _isExpanded,
          builder: (context, child) => Transform.rotate(
            angle: _isExpanded.value ? math.pi / 2 : 0,
            child: Container(
              height: 32.h,
              width: 32.w,
              decoration: BoxDecoration(
                color: Color(0xffFDDEF8),
                borderRadius: BorderRadius.circular(32.w),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: AppColor.pinkButton,
                  size: 16.w,
                ),
              ),
            ),
          ),
        ),
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                ReusableButton(
                  elevation: WidgetStatePropertyAll(0),
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  borderRadius: 8.w,
                  hight: 32.h,
                  width: 123.w,
                  isBoxDecoration: false,
                  fontSize: 11.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w600,
                  textColor: Color(0xffffffff),
                  onPressed: () {
                    debugPrint("Customer ID ${customer.id}");
                    GoRouter.maybeOf(context)?.push(
                        "${AppRouteName.customerEditpage}/${customer.email ?? customer.phoneNumber}/${customer.gender}/${customer.id}");
                  },
                  text: "Edit Customer",
                ),
                ReusableButton(
                  borderRadius: 8.w,
                  hight: 32.h,
                  width: 123.w,
                  text: 'Delete Customer',
                  fontSize: 11.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w600,
                  textColor: AppColor.pinkText,
                  borderSideColor: AppColor.pinkText,
                  buttonBackgroundColor: AppColor.whiteText,
                  isBoxDecoration: false,
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  elevation: WidgetStatePropertyAll(0),
                  onPressed: () {
                    showpop(context: context);
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void showpop({required BuildContext context}) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _isDelete = useState<bool>(false);
          return BlocProvider.value(
              value: context.read<ProfileBloc>(),
              child: Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
                child: AnimatedContainer(
                  duration: Duration.zero,
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(32.w),
                  ),
                  height: _isDelete.value ? (388.h + 45) : 258.h,
                  width: 327.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: "Confirm Delete",
                            fontFamily: AppFont.poppins,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff242424),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableCloseIcon(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            size: 18.h,
                            iconColor: AppColor.pinkButton,
                          ),
                        ],
                      ),
                      _isDelete.value == false
                          ? Column(
                              children: [
                                ReusableText(
                                  text: "All customer details will be deleted. Are you sure to delete the customer?",
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  maxLines: 4,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff8c8c8c),
                                ),
                                SizedBox(
                                  height: 28.h,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        buttonBackgroundColor: Colors.white,
                                        borderRadius: 15.w,
                                        hight: 42.h,
                                        width: double.maxFinite,
                                        isBoxDecoration: true,
                                        boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                        borderSideColor: AppColor.pinkButton,
                                        fontSize: 16.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        textColor: Colors.black,
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        text: "NO",
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        borderRadius: 15.w,
                                        hight: 42.h,
                                        width: double.maxFinite,
                                        text: 'YES',
                                        fontSize: 16.sp,
                                        isBoxDecoration: true,
                                        boxShadowColor: AppColor.pinkButton.withAlpha(60),
                                        fontWeight: FontWeight.w600,
                                        textColor: AppColor.white,
                                        borderSideColor: AppColor.pinkText,
                                        buttonBackgroundColor: AppColor.pinkButton,
                                        fontFamily: AppFont.poppins,
                                        onPressed: () {
                                          _isDelete.value = true;
                                          _isDelete.notifyListeners();
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                ReusableTextField(
                                  isLabelExcluded: true,
                                  excludedLabelText: "Store Id",
                                  enableBorderColor: Colors.black.withAlpha(20),
                                  disabledBorderColor: Colors.black.withAlpha(20),
                                  focusedBorderColor: AppColor.pinkButton,
                                  boderRadius: 8.w,
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                ReusableTextField(
                                  isLabelExcluded: true,
                                  excludedLabelText: "Email",
                                  enableBorderColor: Colors.black.withAlpha(20),
                                  disabledBorderColor: Colors.black.withAlpha(20),
                                  focusedBorderColor: AppColor.pinkButton,
                                  boderRadius: 8.w,
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                ReusableTextField(
                                  isLabelExcluded: true,
                                  obscureText: true,
                                  excludedLabelText: "Password",
                                  enableBorderColor: Colors.black.withAlpha(20),
                                  disabledBorderColor: Colors.black.withAlpha(20),
                                  focusedBorderColor: AppColor.pinkButton,
                                  inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                                  boderRadius: 8.w,
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                                ReusableButton(
                                  borderRadius: 15.w,
                                  hight: 52.h,
                                  width: 190.w,
                                  text: 'Delete Customer',
                                  fontSize: 16.sp,
                                  isBoxDecoration: true,
                                  boxShadowColor: AppColor.pinkButton.withAlpha(60),
                                  fontWeight: FontWeight.w600,
                                  textColor: AppColor.white,
                                  borderSideColor: AppColor.pinkText,
                                  buttonBackgroundColor: AppColor.pinkButton,
                                  fontFamily: AppFont.poppins,
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ));
        });
      },
    );
  }

  void showPopSuspendUsers({required BuildContext context}) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (_) {
        return BlocProvider.value(
            value: context.read<ProfileBloc>(),
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                height: 180.h,
                width: 308.w,
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "Suspend user",
                          fontFamily: AppFont.poppins,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff242424),
                        ),
                        ReusableCloseIcon(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          size: 18.h,
                          iconColor: AppColor.pinkButton,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableText(
                      text: "Are you sure to suspend user?",
                      fontFamily: AppFont.poppins,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff000000),
                    ),
                    SizedBox(
                      height: 28.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          child: ReusableButton(
                              hight: 28.h,
                              width: 75.w,
                              text: 'YES',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.white,
                              borderSideColor: AppColor.pinkText,
                              buttonBackgroundColor: AppColor.pinkButton,
                              fontFamily: AppFont.poppins,
                              onPressed: () {
                                // widget.worker.id;
                                // BlocProvider.of<WorkerBloc>(context).add(
                                //     ListedWorkerDeleteEvent(
                                //         token: context
                                //             .read<GlobalDataCubit>()
                                //             .token!,
                                //         id: widget.worker.id ?? '',
                                //         context: context));
                                // Navigator.of(context).pop();

                                // setState(() {
                                //   currentIndex = widget.index;
                                // });
                              }),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        ReusableButton(
                          elevation: WidgetStatePropertyAll(0),
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          buttonBackgroundColor: Color(0xffD9D9D9),
                          borderRadius: 12.w,
                          hight: 28.h,
                          width: 75.w,
                          isBoxDecoration: false,
                          fontSize: 11.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          textColor: Color(0xff4D4D4D),
                          onPressed: () {},
                          text: "NO",
                          style: TextStyle(
                              fontFamily: AppFont.poppins, fontWeight: FontWeight.w600, color: Color(0xff4D4D4D)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ));
      },
    );
  }

  saveEmailCache(
    String email,
    int id,
  ) async {
    if (email.isNotEmpty) {}
  }
}
