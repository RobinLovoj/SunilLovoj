import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

// class ShowFabRollColors extends StatelessWidget {
//   const ShowFabRollColors({
//     super.key,
//     required this.label,
//     required this.colors,
//     required this.selectedColor,
//     required this.onColorChange,
//   });
//   final String label;
//   final List<String> colors;
//   final int selectedColor;
//   final Function(int index) onColorChange;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.maxFinite,
//       margin: EdgeInsets.symmetric(horizontal: 24.w),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(
//             width: 125.w,
//             child: ReusableText(
//               text: label,
//               overflow: TextOverflow.ellipsis,
//               textStyle: TextStyle(
//                 color: Color(0xff636363),
//                 fontFamily: AppFont.manrope,
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           SizedBox(
//             width: 2.w,
//             child: ReusableText(
//               text: ":",
//               textStyle: TextStyle(
//                 color: Color(0xff000000),
//                 fontFamily: AppFont.manrope,
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           SizedBox(
//               width: 184.w,
//               height: 20.h,
//               child: ListView.builder(
//                 itemCount: colors.length,
//                 shrinkWrap: true,
//                 scrollDirection: Axis.horizontal,
//                 padding: EdgeInsets.zero,
//                 itemBuilder: (context, index) {
//                   return GestureDetector(
//                     onTap: () => onColorChange(index),
//                     child: Container(
//                       padding: EdgeInsets.all(2.w),
//                       margin: EdgeInsets.only(right: 6.w),
//                       width: 22.w,
//                       height: 22.h,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(2.r),
//                         boxShadow: [
//                           BoxShadow(
//                             offset: Offset(0, 1),
//                             blurRadius: 30,
//                             spreadRadius: 0,
//                             color: AppColor.pinkButton.withAlpha(60),
//                           )
//                         ],
//                         border: Border.all(
//                             width: 1.w,
//                             color: selectedColor == index
//                                 ? Color(
//                                     int.parse("0xff${colors[index].replaceAll("#", "")}"),
//                                   )
//                                 : Colors.transparent),
//                       ),
//                       child: Container(
//                         width: 18.w,
//                         height: 18.h,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(2.r),
//                           color: Color(
//                             int.parse("0xff${colors[index].replaceAll("#", "")}"),
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               )),
//         ],
//       ),
//     );
//   }
// }

class ShowFabRollColors extends HookWidget {
  const ShowFabRollColors({
    super.key,
    required this.label,
    required this.colors,
    required this.selectedColor,
    required this.onColorChange,
  });

  final String label;
  final List<Color> colors; // Change to List<Color>
  final int selectedColor;
  final Function(int index) onColorChange;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: tablet.value ? 130.w : 125.w,
            child: ReusableText(
              text: label,
              overflow: TextOverflow.ellipsis,
              textStyle: TextStyle(
                color: Color(0xff636363),
                fontFamily: AppFont.manrope,
                fontSize:tablet.value ?16.sp: 14.sp,
                fontWeight: FontWeight.w600,
              ),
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
            height: 20.h,
            child: ListView.builder(
              itemCount: colors.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => onColorChange(index),
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    margin: EdgeInsets.only(right: 6.w),
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.r),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 30,
                          spreadRadius: 0,
                          color: AppColor.pinkButton.withAlpha(60),
                        )
                      ],
                      border: Border.all(
                          width: 1.w,
                          color: selectedColor == index
                              ? colors[index] // Use the Color directly
                              : Colors.transparent),
                    ),
                    child: Container(
                      width: 18.w,
                      height: 18.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2.r),
                        color: colors[index], // Use the Color directly
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
