import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';
import 'package:lovoj/worker/state/worker_state.dart';

class UserListingCard extends HookWidget with ValidationMixin {
  final Workers worker;
  final int index;
  final VoidCallback onDeleted;

  const UserListingCard({super.key, required this.index, required this.worker, required this.onDeleted});

  @override
  Widget build(BuildContext context) {
    var _isExpanded = useState<bool>(false);
    var userAvtar = useCallback(() {
      if (worker.name == null) {
        return 'GU';
      }
      List<String> temp = worker.name!.split(" ");
      if (temp.where((e) => e.trim().isNotEmpty).length > 1) {
        return "${temp[0][0]}${temp[1][0]}";
      } else if (temp.where((e) => e.trim().isNotEmpty).length > 0) {
        return "${temp[0][0]}${temp[0][temp.length - 1]}";
      } else {
        return "GU";
      }
    }, [worker.name]);

    var role = useCallback(() {
      switch (worker.role) {
        case 'manager':
          return 'Manager';
        case 'mastertailor':
          return 'Master Tailor';
        case 'helper':
          return 'Helper';
        case 'embroidery':
          return 'Embroidery';
        case 'QC':
          return 'Quality Control';
        case 'stitching':
          return 'Stitching';
        case 'cutter':
          return 'Cutter';
        case 'sales':
          return 'Sales';
        default:
          return worker.role;
      }
    }, [worker.role]);
    return BlocConsumer<WorkerBloc, WorkerState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          width: double.maxFinite,
          padding: EdgeInsets.all(13.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadiusDirectional.circular(10.r),
            border: Border.all(color: Color(0xffF1F1F1), width: 1.5.w),
            boxShadow: [
              BoxShadow(
                blurRadius: 44.r,
                offset: Offset(0, 0),
                color: Color(0xFFFF6262).withValues(alpha: 0.10),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              onExpansionChanged: (value) {
                _isExpanded.value = !_isExpanded.value;
              },
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              iconColor: AppColor.pinkButton,
              leading: worker.workerProfileImage != null
                  ? ReusableImage(
                      reusableImageType:
                          worker.workerProfileImage != null ? ReusableImageType.Network : ReusableImageType.Assets,
                      imageUrl: worker.workerProfileImage,
                      assetsImageName: PngImages.userdefaultImg,
                      borderRadius: BorderRadius.circular(100.r),
                      height: 45.w,
                      width: 45.w,
                      boxFit: BoxFit.fitHeight,
                    )
                  : Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.pinkButton.withValues(alpha: 0.7),
                      ),
                      alignment: Alignment.center,
                      width: 45.w,
                      height: 45.w,
                      child: ReusableText(
                        textAlign: TextAlign.center,
                        text: userAvtar().toUpperCase(),
                        color: AppColor.white,
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
              minTileHeight: 47.h,
              title: ReusableText(
                text: worker.name,
                color: Color(0xFF000000),
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
              subtitle: ReusableText(
                text: role(),
                color: Color(0xFF000000),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontFamily: AppFont.poppins,
              ),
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
                        size: 16.sp,
                      ),
                    ),
                  ),
                ),
              ),
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          elevation: WidgetStatePropertyAll(0),
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          borderRadius: 8.w,
                          hight: 32.h,
                          isBoxDecoration: false,
                          fontSize: 11.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          textColor: Color(0xffffffff),
                          onPressed: () {
                            GoRouter.maybeOf(context)?.push(AppRouteName.editUserPageRouteName, extra: worker);
                          },
                          text: "Edit User",
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          borderRadius: 8.w,
                          hight: 32.h,
                          text: 'Delete user',
                          fontSize: 11.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.whiteText,
                          onPressed: () async {
                            bool isDelete = await showpop(context: context);
                            if (isDelete) {
                              BlocProvider.of<WorkerBloc>(context).add(ListedWorkerDeleteEvent(
                                token: context.read<GlobalDataCubit>().token!,
                                id: worker.id ?? '',
                                onDeleted: onDeleted,
                              ));
                              _isExpanded.value = false;
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          borderRadius: 8.w,
                          hight: 32.h,
                          // width: 102.w,
                          text: 'Suspend user',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.whiteText,
                          fontFamily: AppFont.poppins,
                          onPressed: () {
                            showPopSuspendUsers(context: context);
                          },
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<bool> showpop({required BuildContext context}) async {
    bool? result = await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<ProfileBloc>(),
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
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
                        text: "Delete User",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff242424),
                      ),
                      SizedBox(
                        height: 35.h,
                        width: 35.w,
                        child: ReusableCloseIcon(
                          onTap: () {
                            Navigator.pop(context, false);
                          },
                          iconColor: AppColor.pinkButton,
                          size: 18.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  ReusableText(
                    text: "Are you sure to delete user?",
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
                      ReusableButton(
                          hight: 35.h,
                          width: 90.w,
                          text: 'YES',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.white,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.pinkButton,
                          borderRadius: 10.r,
                          fontFamily: AppFont.poppins,
                          onPressed: () {
                            Navigator.of(context).pop(true);
                          }),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableButton(
                        elevation: WidgetStatePropertyAll(0),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        buttonBackgroundColor: Color(0xffD9D9D9),
                        borderRadius: 10.w,
                        hight: 35.h,
                        width: 90.w,
                        isBoxDecoration: false,
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w600,
                        textColor: Color(0xff4D4D4D),
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        text: "NO",
                        style: TextStyle(
                            fontFamily: AppFont.poppins, fontWeight: FontWeight.w600, color: Color(0xff4D4D4D)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return result ?? false;
  }

  void showPopSuspendUsers({required BuildContext context}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return BlocProvider.value(
            value: context.read<ProfileBloc>(),
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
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
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff242424),
                        ),
                        SizedBox(
                          height: 35.h,
                          width: 35.w,
                          child: ReusableCloseIcon(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            iconColor: AppColor.pinkButton,
                            size: 18.sp,
                          ),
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
                        ReusableButton(
                            hight: 35.h,
                            width: 90.w,
                            text: 'YES',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.white,
                            borderSideColor: AppColor.pinkText,
                            buttonBackgroundColor: AppColor.pinkButton,
                            fontFamily: AppFont.poppins,
                            onPressed: () {
                              Navigator.pop(context);
                            }),
                        SizedBox(
                          width: 10.w,
                        ),
                        ReusableButton(
                          elevation: WidgetStatePropertyAll(0),
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          buttonBackgroundColor: Color(0xffD9D9D9),
                          borderRadius: 12.w,
                          hight: 35.h,
                          width: 90.w,
                          isBoxDecoration: false,
                          fontSize: 11.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          textColor: Color(0xff4D4D4D),
                          onPressed: () {
                            Navigator.pop(context);
                          },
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
