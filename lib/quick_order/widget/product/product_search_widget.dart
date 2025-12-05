import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';

class ProductSearchWidget extends StatelessWidget {
  const ProductSearchWidget({
    super.key,
    required this.resultTitle,
    required this.resultCount,
    required this.items,
    required this.onSelected,
    this.isTablet = false,
  });
  final String resultTitle;
  final String resultCount;
  final List<Datum> items;
  final Function(Datum item) onSelected;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (resultTitle.isNotEmpty)
            Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: ReusableText(
                      text: resultTitle.toTitleCase(),
                      fontFamily: AppFont.poppins,
                      fontSize: isTablet ? 20.sp : 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xfff5f5f5),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: ReusableText(
                      text: "$resultCount Results",
                      color: Color(0xff666666),
                      fontFamily: AppFont.poppins,
                      fontSize: isTablet ? 14.sp : 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(height: 24.h),
          GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 4 : 3,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 20.h,
              childAspectRatio: isTablet ? 0.75 : 0.95,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  onSelected(items[index]);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 6.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      width: 1.w,
                      color: Colors.grey.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: SizedBox.expand(
                            child: ReusableImage(
                              imageUrl: items[index].productImage,
                              reusableImageType: ReusableImageType.Network,
                              borderRadius: BorderRadius.circular(12.r),
                              boxFit: BoxFit.contain,
                              gaplessPlayback: true,
                            ),
                          ),
                        ),
                      ),
                      // Text Container
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        child: ReusableText(
                          text: items[index].gender?.categories?.isNotEmpty == true
                              ? (items[index].gender!.categories!.first.name)
                              : (items[index].name ?? ''),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          fontFamily: AppFont.poppins,
                          fontSize: isTablet ? 16.sp : 12.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
