import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/stylist/model/stylist_product_search_model.dart';

class StylistProductSearchWidget extends StatelessWidget {
  const StylistProductSearchWidget({
    super.key,
    required this.resultTitle,
    required this.resultCount,
    required this.items,
    required this.onSelected,
  });
  final String resultTitle;
  final String resultCount;
  final List<AllProduct> items;
  final Function(AllProduct item) onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: double.maxFinite,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    flex: 4,
                    child: ReusableText(
                      text: resultTitle.toTitleCase(),
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    )),
                SizedBox(
                  width: 10.w,
                ),
                Expanded(
                  flex: 1,
                  child: ReusableText(
                    text: 'Result "${resultCount}"',
                    color: AppColor.pinkButton,
                    fontFamily: AppFont.poppins,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          ListView.separated(
            itemCount: items.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  onSelected(items[index]);
                },
                child: Container(
                  width: double.maxFinite,
                  color: Colors.white,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          width: 115.w,
                          height: 92.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.w),
                            border: Border.all(
                              width: 1.w,
                              color: Colors.black.withValues(alpha: 0.2),
                            ),
                          ),
                          child: ReusableImage(
                            imageUrl: items[index].productImage,
                            reusableImageType: ReusableImageType.Network,
                            borderRadius: BorderRadius.circular(20.w),
                            boxFit: BoxFit.fitHeight,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.w,
                      ),
                      Expanded(
                        flex: 4,
                        child: Container(
                          child: ReusableText(
                            text: items[index].gender!.categories![0].name,
                            maxLines: 3,
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(
              height: 20.h,
            ),
          )
        ],
      ),
    );
  }
}
