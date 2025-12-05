import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_tab/reusable_botom_nav.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/worker/task_actions/presentation/worker_available_tab.dart';
import 'package:lovoj/worker/task_actions/presentation/worker_completed_tab.dart';
import 'package:lovoj/worker/task_actions/presentation/worker_on_going_tab.dart';

class WorkerHomePage extends HookWidget {
  final String role;
  const WorkerHomePage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    var selectedTab = useState<int>(0);

    return Scaffold(
      appBar: ReusableAppBar(
        leading: CircleAvatar(
          backgroundColor: AppColor.pinkButton,
          radius: 20.r,
          child: Icon(
            Feather.user,
            color: AppColor.white,
            size: 24.sp,
          ),
        ),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReusableText(
              text: "${context.read<GlobalDataCubit>().userName?.toTitleCase()}",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
            ReusableText(
              text: '"${context.read<GlobalDataCubit>().storeNumber}"',
              fontSize: 12.sp,
              color: AppColor.pinkButton,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        actions: [
          ShrinkButton(
            child: Icon(
              Feather.refresh_ccw,
              color: AppColor.pinkButton,
              size: 24.sp,
            ),
            onPressed: () {
              Future.wait([]);
            },
          ),
          SizedBox(
            width: 20.w,
          ),
          ReusableSvg(
            onTap: () {
              ReusableSnackbar(message: "Coming Soon").showSnackMessage();
            },
            imageName: SvgImages.search_lense,
          ),
          SizedBox(
            width: 20.w,
          ),
          ReusableSvg(
            onTap: () {
              ReusableSnackbar(message: "Coming Soon").showSnackMessage();
            },
            imageName: SvgImages.notificationLogo,
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
              bottom: false,
              child: IndexedStack(
                index: selectedTab.value,
                children: [
                  WorkerAvailableTab(
                    bottomPadding: 60.h,
                    role: role,
                  ),
                  WorkerOnGoingTab(
                    bottomPadding: 60.h,
                    role: role,
                  ),
                  WorkerCompletedTab(
                    bottomPadding: 60.h,
                    role: role,
                  ),
                  Container(
                    child: Center(
                      child: ReusableText(text: "Setting"),
                    ),
                  )
                ],
              )),
          Positioned(
            bottom: 20.h,
            left: 10.w,
            right: 10.w,
            child: ReusableBottomNavigation(
              height: 60.h,
              onTap: (index) {
                selectedTab.value = index;
              },
              currentIndex: selectedTab.value,
              items: [
                ReusableBottomNavItem(
                  icon: Icon(
                    MaterialIcons.add_task,
                    size: 20.sp,
                  ),
                  label: 'Available',
                ),
                ReusableBottomNavItem(
                  icon: Icon(
                    MaterialCommunityIcons.progress_clock,
                    size: 20.sp,
                  ),
                  label: 'On-Going',
                ),
                ReusableBottomNavItem(
                  icon: Icon(
                    AntDesign.checkcircle,
                    size: 20.sp,
                  ),
                  label: 'Completed',
                ),
                ReusableBottomNavItem(
                  icon: Icon(
                    AntDesign.setting,
                    size: 20.sp,
                  ),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
