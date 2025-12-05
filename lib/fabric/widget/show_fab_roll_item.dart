import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ShowFabRollItem extends HookWidget {
  const ShowFabRollItem({
    super.key,
    required this.label,
    required this.text,
    this.isMultiLine = false,
    this.isMargin = true,
    this.isBold = true,
    this.isCopyEnabled = false,
    this.toTileCase = true,
  });
  final String label;
  final String text;
  final bool isMargin;
  final bool isMultiLine;
  final bool isBold;
  final bool isCopyEnabled;
  final bool toTileCase;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      width: double.maxFinite,
      margin: isMargin ? EdgeInsets.symmetric(horizontal: 24.w) : EdgeInsets.zero,
      child: Row(
        crossAxisAlignment: isMultiLine ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: tablet.value ? 130.w : 125.w,
            child: ReusableText(
              text: label,
              overflow: TextOverflow.ellipsis,
              maxLines: isMultiLine ? 2 : 1,
              color: Color(0xff636363),
              fontFamily: AppFont.manrope,
              fontSize: tablet.value ? 16.sp : 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            width: 2.w,
            child: ReusableText(
              text: ":",
              textStyle: TextStyle(
                color: Color(0xff000000),
                fontFamily: AppFont.manrope,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(
            width: 184.w,
            child: isCopyEnabled
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 150.w,
                        child: ReusableText(
                          text: toTileCase ? text.toTitleCase() : text,
                          maxLines: isMultiLine ? 2 : 1,
                          overflow: TextOverflow.ellipsis,
                          color: Color(0xff000000),
                          fontFamily: AppFont.manrope,
                          fontSize: tablet.value ? 16.sp : 14.sp,
                          fontWeight: isMultiLine
                              ? isBold
                                  ? FontWeight.w600
                                  : FontWeight.w500
                              : FontWeight.w600,
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          await Clipboard.setData(ClipboardData(text: text)).then((_) {
                            ReusableSnackbar(
                                    message: "Fabric Dashnumber Copied to Clipboard",
                                    isDefault: false,
                                    snackBarDuration: Duration(seconds: 1))
                                .showSnackMessage();
                          });
                        },
                        child: Icon(
                          Feather.clipboard,
                          size: tablet.value ? 20.sp : 18.sp,
                          color: AppColor.pinkButton,
                        ),
                      )
                    ],
                  )
                : ReusableText(
                    text: toTileCase ? text.toTitleCase() : text,
                    maxLines: isMultiLine ? 2 : 1,
                    overflow: TextOverflow.ellipsis,
                    color: Color(0xff000000),
                    fontFamily: AppFont.manrope,
                    fontSize: tablet.value ? 16.sp : 14.sp,
                    fontWeight: isMultiLine
                        ? isBold
                            ? FontWeight.w600
                            : FontWeight.w500
                        : FontWeight.w600,
                  ),
          ),
        ],
      ),
    );
  }
}
