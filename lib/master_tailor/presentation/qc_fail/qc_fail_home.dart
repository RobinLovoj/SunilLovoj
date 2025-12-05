// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/cutter/mock_data/cutter_mock_data.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/master_tailor/presentation/qc_fail/qc_fail_card_item_list.dart';
import 'package:lovoj/quality_control/mock_data/quality_control_mock_data.dart';

class QualityControlFailPage extends HookWidget {
  final List<CutterFiltterItem>? optionList;
  QualityControlFailPage({
    this.optionList,
  });

  @override
  Widget build(BuildContext context) {
    final _scrollController = useScrollController();
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SpeedDial(
        backgroundColor: AppColor.pinkButton,
        overlayColor: AppColor.black,
        overlayOpacity: 0.5,
        animatedIcon: AnimatedIcons.menu_close,
        children: [
          SpeedDialChild(
            onTap: () {},
            backgroundColor: Colors.green,
            label: 'Completed',
            labelBackgroundColor: AppColor.white,
            labelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 12.sp,
              color: AppColor.black,
            ),
            child: Icon(
              Icons.task_alt,
              color: AppColor.white,
              size: 24.sp,
            ),
          ),
          SpeedDialChild(
            onTap: () {},
            backgroundColor: Color(0xffFFAB07),
            label: 'On-Going',
            labelBackgroundColor: AppColor.white,
            labelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 12.sp,
              color: AppColor.black,
            ),
            child: Icon(
              Entypo.cycle,
              color: AppColor.white,
              size: 24.sp,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ReusablebackButton(),
                  ReusableRichText(
                    richData: [
                      RichTextModel(
                        text: 'Quality Control Fail'.toTitleCase(),
                        textColor: AppColor.pinkText,
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  ShrinkButton(
                    child: Icon(
                      Feather.log_out,
                      color: AppColor.pinkButton,
                    ),
                    onPressed: () {
                      SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                      SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                      SecureStorage()
                          .deleteSecureData('token')
                          .then((value) => GoRouter.of(context).go(AppRouteName.categorySectionRouteName));
                      context.read<HomeBloc>().stores?.clear();
                      context.read<DrawerCubit>().isHome = true;
                      context.read<DrawerCubit>().currentIndex = 0;
                    },
                  )
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: ReusableText(
                  text: "Available Tasks",
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                  color: AppColor.black,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              ReusableSearchBox(
                searchHint: 'Search',
                borderRadius: 12.r,
                borderColor: Color.fromARGB(255, 167, 167, 167),
                isFilter: true,
                onFilterTap: () {},
                onSearchTap: (query) {},
                onSearchQuery: (value) {},
              ),
              SizedBox(
                height: 10.h,
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    physics: BouncingScrollPhysics(),
                    shrinkWrap: true,
                    separatorBuilder: (context, index) => SizedBox(
                      height: 20.h,
                    ),
                    itemCount: qualityControlProductList.length,
                    itemBuilder: (context, index) {
                      return HookBuilder(
                        builder: (context) {
                          return QualityControlFailCard(
                            item: qualityControlProductList[index],
                            index: index,
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
