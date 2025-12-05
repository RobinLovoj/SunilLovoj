import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/drawer_menu/mock_data/menu_list.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/localization/app_localization.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;

class ManagerMenu extends StatefulWidget {
  const ManagerMenu({super.key, required this.onMenuTap});
  final Function(int index) onMenuTap;

  @override
  State<ManagerMenu> createState() => _DesignerMenuState();
}

class _DesignerMenuState extends State<ManagerMenu> {
  TextStyle tileTextStyle = TextStyle(
    color: Color(0xff000000),
    fontSize: ScreenUtil().setSp(16),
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
      radius: 14.r,
      backgroundColor: AppColor.pinkButton.withValues(alpha: 0.15),
      child: Padding(
        padding: EdgeInsets.all(padding ?? 5.w),
        child: SvgPicture.asset(
          icon,
          width: width ?? 16.w,
          height: height ?? 16.w,
          fit: BoxFit.fitHeight,
          alignment: Alignment.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: !context.read<DrawerCubit>().isHome ? managerMenuTypeoneList.length : managerMenuTypetwoList.length,
        separatorBuilder: (context, index) => SizedBox(
          height: 20.h,
        ),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          var item =
              !context.read<DrawerCubit>().isHome ? managerMenuTypeoneList[index] : managerMenuTypetwoList[index];
          return Container(
              child: ListTile(
            onTap: () {
              widget.onMenuTap(index);
            },
            dense: true,
            visualDensity: VisualDensity(horizontal: 0, vertical: -4),
            leading: lIstItemsIcon(
              context,
              item.iconName,
            ),
            title: index == managerMenuTypeoneList.length - 1 || index == managerMenuTypetwoList.length - 1
                ? ReusableText(
                    text: getTranslated('logout', context),
                    color: Color(0xff000000),
                    fontSize: ScreenUtil().setSp(20),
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
