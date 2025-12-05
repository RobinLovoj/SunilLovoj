import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/drawer_menu/mock_data/menu_list.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DesignerMenu extends HookWidget {
  DesignerMenu({super.key, required this.onMenuTap});
  final Function(int index) onMenuTap;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    TextStyle tileTextStyle = TextStyle(
      color: Color(0xff000000),
      fontSize: tablet.value ? 20.sp : ScreenUtil().setSp(16),
      fontWeight: FontWeight.w500,
      fontFamily: AppFont.poppins,
    );
    lIstItemsIcon(
      BuildContext context,
      icon, {
      double? width,
      double? height,
      double? containerWidth,
      double? containerHeight,
      double? padding,
    }) {
      return CircleAvatar(
        radius: tablet.value ? 18.r : 14.r,
        backgroundColor: AppColor.pinkButton.withValues(alpha: 0.15),
        child: Padding(
          padding: EdgeInsets.all(padding ?? 5.w),
          child: SvgPicture.asset(
            icon,
            width: width ?? (tablet.value ? 20.w : 16.w),
            height: height ?? (tablet.value ? 20.w : 16.w),
            fit: BoxFit.fitHeight,
            alignment: Alignment.center,
          ),
        ),
      );
    }

    return Container(
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount:
            !context.read<DrawerCubit>().isHome ? designerMenuTypeoneList.length : designerMenuTypetwoList.length,
        separatorBuilder: (context, index) => SizedBox(
          height: 20.h,
        ),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          var item =
              !context.read<DrawerCubit>().isHome ? designerMenuTypeoneList[index] : designerMenuTypetwoList[index];
          return Container(
              child: ListTile(
            onTap: () {
              onMenuTap(index);
            },
            dense: true,
            visualDensity: VisualDensity(horizontal: 0, vertical: -3),
            leading: lIstItemsIcon(
              context,
              item.iconName,
            ),
            minLeadingWidth: 30.w,
            title: index == designerMenuTypeoneList.length - 1 || index == designerMenuTypetwoList.length - 1
                ? ReusableText(
                    text: getTranslated('logout', context),
                    color: Color(0xff000000),
                    fontSize: tablet.value ? 24.sp : ScreenUtil().setSp(20),
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFont.poppins,
                  )
                : ReusableText(text: getTranslated(item.title, context), textStyle: tileTextStyle),
          ));
        },
      ),
    );
  }
}
