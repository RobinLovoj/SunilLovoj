
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_rating.dart';
import 'package:lovoj/app/aap_widgets/reuable_image_viewer/reusable_image_viewer.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_like_button/reusable_likebutton.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_fabric_fabric_home_model.dart';

class FindFabricHomeCard extends HookWidget {
  final FindFabricFabrics findFabric;
  FindFabricHomeCard({
    super.key,
    required this.findFabric,
  });

  @override
  Widget build(BuildContext context) {
    var isLiked = useState<bool>(false);
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadiusDirectional.circular(
          25.w,
        ),
        border: Border.all(color: AppColor.pinkButtonShadowColor, width: 1),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            color: Color(0xFF0000000D).withAlpha(5),
            blurRadius: 60,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 15.h, left: 15.w, right: 15.w),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReusableImageView(image: findFabric.fabImage),
                        ));
                  },
                  child: ReusableImage(
                    imageUrl: findFabric.fabImage,
                    height: 120.h,
                    boxFit: BoxFit.fitWidth,
                    width: 360.w,
                    borderRadius: BorderRadius.circular(25.sp),
                  ),
                ),
                SizedBox(
                  height: 14.h,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: '${findFabric.fabName}',
                      color: Color(0xFF252836),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.poppins,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ReusableLikeButton(
                          isFav: isLiked.value,
                          likeButtonCallBack: (value) {
                            isLiked.value = value;
                            isLiked.notifyListeners();
                          },
                          totalLike: 0,
                          showLikeCount: false,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        ReusableSvg(
                          onTap: () async {
                            // await AppDynamicLinks().createPostDynamicLink(findFabric.storeNumber.toString(),
                            //     description: '', title: '', imageUrl: findFabric.fabImage ?? AppConstData.defaultImageUrl);
                          },
                          imageName: SvgImages.share,
                          fit: BoxFit.fill,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 4.h,
                ),
                Container(
                  width: double.maxFinite,
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: [
                      ReusableText(
                        text: '₹${findFabric.perMeterPrice}',
                        color: AppColor.pinkButton,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      ReusableText(
                        text: '/mtr',
                        color: Color(0xFF252836),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: findFabric.shopType != null && findFabric.shopType!.isNotEmpty ? 10.h : 0,
                ),
                findFabric.shopType != null && findFabric.shopType!.isNotEmpty
                    ? Container(
                        width: double.maxFinite,
                        child: ReusableText(
                          text: '${findFabric.shopType ?? 'NA'}',
                          color: Color(0xFF252836),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: 20.h,
                ),
                Container(
                  child: Row(
                    children: [
                      ReusableRating(
                        starCount: 5,
                        rating: 2,
                        onRatingChanged: (p0) {},
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableText(
                        text: '(320 Review)',
                        color: Color(0xFF252836),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          SizedBox(
            height: 34.h,
            child: ReusableButton(
              boderWidth: 3,
              width: double.maxFinite,
              customBorderRadius: BorderRadiusDirectional.only(bottomStart: Radius.circular(18.r), bottomEnd: Radius.circular(18.r)),
              onPressed: () {
                GoRouter.maybeOf(context)!.push('${AppRouteName.shopProductRoute}?dashNumber=${findFabric.fabDashNumber}&id=${findFabric.id}');
              },
              text: 'Order Now',
              textColor: AppColor.whiteText,
              buttonBackgroundColor: Color(0xFFF603D0),
              borderSideColor: AppColor.pinkButtonShadowColor,
            ),
          ),
        ],
      ),
    );
  }
}
