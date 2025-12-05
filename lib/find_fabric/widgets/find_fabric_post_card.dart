import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/find_fabric/bloc/find_fabric_bloc.dart';
import 'package:lovoj/find_fabric/event/find_fabric_event.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/find_fabric/state/find_fabric_state.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class FindFabricPostCard extends HookWidget {
  final Fabric findFabric;
  FindFabricPostCard({
    super.key,
    required this.findFabric,
  });

  @override
  Widget build(BuildContext context) {
    final _bloc = useMemoized<FindFabricBloc>(() => sl<FindFabricBloc>());
    var _store = useState<StoreModel>(StoreModel());
    final tablet = useListenable(isTablet);

    useEffect(() {
      _bloc.add(FindFabricStoreDetailsevent(storeNumber: findFabric.storeNumber ?? ''));

      return () {};
    }, []);

    return BlocConsumer<FindFabricBloc, FindFabricHomeState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is FindFabricStoreDetailState) {
          _store.value = state.store;
          _store.notifyListeners();
        }
      },
      builder: (context, state) {
        return LayoutBuilder(builder: (context, constraints) {
          return Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusDirectional.circular(25.r),
                border: Border.all(color: AppColor.pinkButtonShadowColor, width: 1.w),
                boxShadow: [BoxShadow(offset: Offset(0, 4), color: Color(0xFF0000000D).withValues(alpha: 0.05))]),
            child: Wrap(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: constraints.minWidth * 0.02,
                      left: constraints.minWidth * 0.04,
                      right: constraints.minWidth * 0.04),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReusableImageView(image: findFabric.fabImage),
                          ));
                    },
                    child: ReusableImage(
                      imageUrl: findFabric.fabImage,
                      height: tablet.value ? 150.h : 114.h,
                      boxFit: BoxFit.fitWidth,
                      width: double.maxFinite,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 10.w,
                    ),
                    SizedBox(
                      width: tablet.value ? 540.w : 290.w,
                      child: Padding(
                        padding: EdgeInsets.only(left: constraints.minWidth * 0.04, top: 10, bottom: 40.h),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            SizedBox(
                              height: 10.h,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ReusableLikeButton(
                                  totalLike: 0,
                                  isFav: false,
                                  likeButtonCallBack: (p0) {},
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                ReusableSvg(
                                  onTap: () async {
                                    debugPrint('shareTap');
                                    // await AppDynamicLinks().createPostDynamicLink(findFabric.storeNumber.toString(),
                                    //     description: '', title: '', imageUrl: findFabric.fabImage ?? AppConstData.defaultImageUrl);
                                  },
                                  imageName: SvgImages.share,
                                  fit: BoxFit.fill,
                                  width: tablet.value ? 58.w : 44.w,
                                  height: tablet.value ? 58.w : 44.w,
                                ),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: _store.value.name,
                                  color: Color(0xFF252836),
                                  fontSize: tablet.value ? 24.sp : 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            ReusableText(
                              text: 'Store Number - ${findFabric.storeNumber ?? ''}',
                              color: Color(0xFF252836),
                              fontSize: tablet.value ? 20.sp : 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            Row(
                              children: [
                                ReusableSvg(imageName: SvgImages.associate),
                                SizedBox(
                                  width: 10.w,
                                ),
                                ReusableText(
                                  text: 'Associate',
                                  color: Color(0xFF252836),
                                  fontSize: tablet.value ? 20.sp : 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            Row(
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
                                  fontSize: tablet.value ? 15.sp : 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            ReusableText(
                              text: 'About Us',
                              fontSize: tablet.value ? 24.sp : 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            ReusableText(
                              text: _store.value.storeDescription,
                              fontSize: tablet.value ? 18.sp : 14.sp,
                              maxLines: 10,
                              overflow: TextOverflow.visible,
                              textAlign: TextAlign.justify,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 8.0.h,
                  ),
                  child: SizedBox(
                    height: 47.h,
                    child: ReusableButton(
                      boderWidth: 3.w,
                      width: double.maxFinite,
                      customBorderRadius: BorderRadiusDirectional.only(
                          bottomStart: Radius.circular(18.r), bottomEnd: Radius.circular(18.r)),
                      onPressed: () {
                        GoRouter.maybeOf(context)!.push(
                            '${AppRouteName.shopProductRoute}?dashNumber=${findFabric.fabDashNumber}&id=${findFabric.id}');
                      },
                      text: 'Checkout',
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      textColor: AppColor.whiteText,
                      buttonBackgroundColor: Color(0xFFF603D0),
                      borderSideColor: AppColor.pinkButtonShadowColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }
}
