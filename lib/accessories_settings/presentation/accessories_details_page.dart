// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_bloc.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_event.dart';
import 'package:lovoj/accessories_settings/mockData/callback_class.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/fabric/widget/show_fab_roll_item.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AcessoriesDetailsPage extends HookWidget {
  final AccessoriesSetupCallBack callBack;
  AcessoriesDetailsPage({
    required this.callBack,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      appBar: ReusableAppBar(
          title: ReusableText(
            text: "Accessories Details",
            fontSize: 20.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w400,
          ),
          leading: ReusablebackButton(
            onPress: () {
              BlocProvider.of<AccessoriesSetupBloc>(context).add(AccessoriesSetupGallaryEvent(
                  storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, page: 1));
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRouteName.defaultRoute);
              }
            },
          )),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          width: double.maxFinite,
          margin: EdgeInsets.symmetric(vertical: 15.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ShrinkButton(
                      child: Icon(
                        Feather.trash,
                        color: AppColor.pinkButton,
                        size: tablet.value ? 24.sp : 18.sp,
                      ),
                      onPressed: () {
                        ReusableDailog(
                            context: context,
                            alertActions: [
                              ReusableButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                width: 80.w,
                                hight: 36.h,
                                buttonBackgroundColor: Colors.white,
                                borderSideColor: AppColor.pinkButton,
                                fontSize: 14.sp,
                                textColor: AppColor.black,
                                text: "No",
                              ),
                              HookBuilder(builder: (context) {
                                var _isDeleting = useState<bool>(false);
                                return ReusableButton(
                                  onPressed: () {
                                    _isDeleting.value = true;
                                    _isDeleting.notifyListeners();
                                    BlocProvider.of<AccessoriesSetupBloc>(context).add(AccessoriesDeleteEvent(
                                      id: callBack.details.id ?? '',
                                      onDelete: () {
                                        _isDeleting.value = false;
                                        _isDeleting.notifyListeners();
                                        //  remove Accessories from list
                                        callBack.onDelete();
                                        // Close Popup
                                        Navigator.pop(context);
                                        // Change Page
                                        Navigator.pop(context);
                                      },
                                    ));
                                  },
                                  loadingColorLeftDot: AppColor.white,
                                  loadingColorRightDot: AppColor.white,
                                  isLoading: _isDeleting.value,
                                  width: 80.w,
                                  hight: 36.h,
                                  fontSize: 14.sp,
                                  text: "Yes",
                                );
                              }),
                            ],
                            titlePadding: EdgeInsets.all(15),
                            alertTitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: "Delete Accessories",
                                  fontSize: tablet.value ? 18.sp : 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.black,
                                ),
                                InkWell(
                                  child: Icon(
                                    AntDesign.closecircle,
                                    color: AppColor.pinkButton,
                                  ),
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                )
                              ],
                            ),
                            borderRadius: 12.r,
                            barrierDismiss: true,
                            alertContent: ReusableText(
                              text:
                                  "Are you sure you want to delete this Accessories? By Deleting you will loose this Accessories forever",
                              fontSize: 14.sp,
                              maxLines: 6,
                              fontWeight: FontWeight.w400,
                              color: Color.fromARGB(255, 143, 143, 143),
                            )).alert();
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: tablet.value ? 20.h : 10.h,
              ),
              Container(
                width: double.maxFinite,
                height: tablet.value ? 400.h : 350.h,
                margin: EdgeInsets.symmetric(horizontal: 24.w),
                decoration: BoxDecoration(
                  border: Border.all(width: 1.w, color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ReusableImage(
                  reusableImageType: ReusableImageType.Network,
                  imageUrl: callBack.details.readymadeAccessoriesImage![0],
                  boxFit: BoxFit.cover,
                  width: 360.w,
                  borderRadius: BorderRadius.circular(12.r),
                  height: tablet.value ? 400.h : 350.h,
                ),
              ),
              SizedBox(
                height: tablet.value
                    ? 24.h
                    : callBack.details.readymadeAccessoriesImage!.length > 1
                        ? 10.h
                        : 0,
              ),
              callBack.details.readymadeAccessoriesImage!.length > 1
                  ? Container(
                      height: 100.h,
                      margin: EdgeInsets.symmetric(horizontal: 24.w),
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return Container(
                            width: tablet.value ? 110.w : 80.w,
                            height: tablet.value ? 130.h : 80.h,
                            decoration: BoxDecoration(
                              border: Border.all(width: 1.w, color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: ReusableImage(
                              reusableImageType: ReusableImageType.Network,
                              imageUrl: callBack.details.readymadeAccessoriesImage![index + 1],
                              boxFit: BoxFit.cover,
                              width: tablet.value ? 110.w : 80.w,
                              borderRadius: BorderRadius.circular(12.r),
                              height: tablet.value ? 130.h : 80.h,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(
                          width: 10.w,
                        ),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        addRepaintBoundaries: true,
                        itemCount: callBack.details.readymadeAccessoriesImage!.length - 1,
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: tablet.value ? 28.h : 24.h,
              ),
              ShowFabRollItem(
                label: "Product Name",
                text: callBack.details.productName ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Quantity",
                text: callBack.details.quantity ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Gender",
                text: callBack.details.gender ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "HSN/SAC Code",
                text: callBack.details.hsnSacCode ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Product \nDescription",
                text: callBack.details.productDescription ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              SizedBox(
                height: 25.h,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
