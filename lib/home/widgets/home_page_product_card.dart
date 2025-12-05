import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/app_rating.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_like_button/reusable_likebutton.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class HomePageProductCard extends HookWidget {
  final StoreModel? store;
  final int index;
  HomePageProductCard({
    super.key,
    this.store,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var isRatingUpdate = useState<bool>(false);
    var isLiked = useState<bool>(false);
    var totalLike = useState<int>(0);
    final tablet = useListenable(isTablet);

    useEffect(() {
      isRatingUpdate.value =
          (store?.userRatings?.any((element) => element.userId == context.read<GlobalDataCubit>().userId) ?? false);
      isRatingUpdate.notifyListeners();
      isLiked.value = store?.userLikes?.indexWhere((e) => e.userId == context.read<GlobalDataCubit>().userId) != -1;
      totalLike.value = store?.totalLike ?? 0;
      return () {};
    }, []);

    return LayoutBuilder(builder: (context, constraints) {
      return Container(
        margin: EdgeInsets.only(bottom: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadiusDirectional.circular(
            tablet.value ? 12.r : 25.r,
          ),
          border: Border.all(
            color: AppColor.pinkButtonShadowColor,
            width: 1.w,
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 60.r,
              color: Color.fromARGB(5, 0, 0, 0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: constraints.minWidth * 0.04),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: tablet.value ? 150.w : 114.w,
                    child: (store?.fabImages?.isEmpty ?? false)
                        ? Padding(
                            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(5)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  child: ReusableImage(
                                    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                    height: tablet.value ? 150.w : 114.w,
                                    width: tablet.value ? 150.w : 114.w,
                                    boxFit: BoxFit.cover,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      top: ScreenUtil().setHeight(8.0), bottom: ScreenUtil().setHeight(5)),
                                  child: SizedBox(
                                    height: ScreenUtil().setHeight(120),
                                    child: GridView.builder(
                                      padding: EdgeInsets.zero,
                                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          childAspectRatio: 1,
                                          crossAxisSpacing: 10,
                                          mainAxisSpacing: 10),
                                      shrinkWrap: true,
                                      itemCount: 4,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) => InkWell(
                                        child: ReusableImage(
                                          width: tablet.value ? 120.w : 50.w,
                                          height: tablet.value ? 120.w : 50.w,
                                          boxFit: BoxFit.cover,
                                          imageUrl:
                                              'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(5)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    GoRouter.of(context).push(
                                        '${AppRouteName.shopProductRoute}?dashNumber=${store?.fabImages?[0].fabDashNumber}&storeNumber=${store?.storeNumber}&id=${store?.fabImages?[0].id}');
                                  },
                                  child: ReusableImage(
                                    imageUrl: store?.fabImages?[0].fabImage,
                                    height: tablet.value ? 150.w : 114.w,
                                    width: tablet.value ? 150.w : 114.w,
                                    boxFit: BoxFit.cover,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 8.0.h, bottom: 5.h),
                                  child: SizedBox(
                                    height: tablet.value ? 170.h : 120.h,
                                    child: (store?.fabImages?.isEmpty ?? false)
                                        ? Center(
                                            child: Padding(
                                            padding: EdgeInsets.only(top: 200.h),
                                            child: ReusableText(text: 'No Image on Store'),
                                          ))
                                        : GridView.builder(
                                            padding: EdgeInsets.zero,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              childAspectRatio: 1,
                                              crossAxisSpacing: 10.h,
                                              mainAxisSpacing: 10.w,
                                            ),
                                            shrinkWrap: true,
                                            itemCount: (store?.fabImages != null
                                                ? store!.fabImages!.length > 5
                                                    ? 4
                                                    : store!.fabImages!.length
                                                : 0),
                                            physics: NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return index < (store!.fabImages!.length - 1)
                                                  ? InkWell(
                                                      onTap: () {
                                                        GoRouter.of(context).push(
                                                          '${AppRouteName.shopProductRoute}?dashNumber=${store?.fabImages?[index + 1].fabDashNumber}&storeNumber=${store?.storeNumber}&id=${store?.fabImages?[index + 1].id}',
                                                        );
                                                      },
                                                      child: ReusableImage(
                                                        width: tablet.value ? 120.w : 50.w,
                                                        height: tablet.value ? 120.w : 50.w,
                                                        boxFit: BoxFit.cover,
                                                        imageUrl: store?.fabImages?[index + 1].fabImage,
                                                      ),
                                                    )
                                                  : SizedBox.shrink();
                                            }),
                                  ),
                                ),
                                store?.fabImages != null && store!.fabImages!.length > 4
                                    ? InkWell(
                                        onTap: () {
                                          context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                                        },
                                        child: ReusableText(
                                          text: '+ More',
                                          color: AppColor.pinkText,
                                          fontSize: tablet.value ? 18.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    : SizedBox.shrink()
                              ],
                            ),
                          ),
                  ),
                  SizedBox(
                    width: ScreenUtil().setWidth(10),
                  ),
                  SizedBox(
                    width: tablet.value ? 320.w : 180.w,
                    child: Wrap(
                      spacing: 10.w,
                      runSpacing: 10.w,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 0.0.h),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ReusableLikeButton(
                                totalLike: totalLike.value,
                                isFav: isLiked.value,
                                iconSize: tablet.value ? 32.sp : 24.sp,
                                likeButtonCallBack: (p0) {
                                  if (isLiked.value) {
                                    isLiked.value = p0;
                                    isLiked.notifyListeners();
                                    if (p0) {
                                      totalLike.value++;
                                    } else {
                                      totalLike.value--;
                                    }
                                    totalLike.notifyListeners();
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(HomePageLikeDislikeEvent(
                                    context: context,
                                    id: store?.id,
                                    isLike: p0,
                                    storeId: store?.storeType,
                                    token: context.read<GlobalDataCubit>().token,
                                  ));
                                },
                                id: store?.id,
                                storeType: store?.storeType,
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              ShrinkButton(
                                child: Icon(
                                  AntDesign.sharealt,
                                  color: AppColor.black,
                                  size: tablet.value ? 24.sp : 18.sp,
                                ),
                                onPressed: () async {
                                  AppsFlyerLink().createShareLink('?deffer=VSTR${store?.storeNumber}',
                                      shareMessage:
                                          "${store?.name} ${store?.storeDescription ?? AppConstData.defaultDescription}",
                                      shareSubject:
                                          "Check Out This Amazing Store `${store?.name}` I Found on Lovoj Business.");
                                },
                              ),
                            ],
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Flexible(
                              child: ReusableText(
                                text: store?.name,
                                color: Color(0xFF252836),
                                fontSize: tablet.value ? 20.sp : 16.sp,
                                overflow: TextOverflow.clip,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: 'Store Number -',
                              color: Color(0xFF252836),
                              fontSize: tablet.value ? 20.sp : 16.sp,
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            ReusableText(
                              text: "${store?.storeNumber}",
                              color: Color(0xFF252836),
                              overflow: TextOverflow.ellipsis,
                              fontSize: tablet.value ? 20.sp : 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        ReusableText(
                          text: '${DateFormat("dd MMM hh:mm a").format(DateTime.parse(store!.createdAt!).toLocal())}',
                          color: Color(0xFF252836),
                          fontSize: tablet.value ? 20.sp : 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: tablet.value ? 24.w : 18.w,
                              height: tablet.value ? 24.w : 18.w,
                              child: ReusableSvg(
                                imageName: SvgImages.associate,
                                color: Color(0xFF979797),
                                width: tablet.value ? 24.w : 18.w,
                                height: tablet.value ? 24.w : 18.w,
                              ),
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(10),
                            ),
                            ReusableText(
                              text: 'Apply credits',
                              color: Color(0xFF252836),
                              fontSize: tablet.value ? 20.sp : 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(10),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_outlined,
                              size: tablet.value ? 24.sp : 20.sp,
                              color: AppColor.pinkButton,
                            )
                          ],
                        ),
                        Row(
                          children: [
                            ReusableRating(
                              onRatingChanged: (p0) {
                                BlocProvider.of<HomeBloc>(context).add(
                                  HomePageRatingEvent(
                                    isForUpdate: isRatingUpdate.value,
                                    context: context,
                                    id: store?.id,
                                    rating: p0,
                                    token: context.read<GlobalDataCubit>().token,
                                  ),
                                );
                                if (BlocProvider.of<HomeBloc>(context).isRated) {
                                  if (isRatingUpdate.value == false) {
                                    isRatingUpdate.value = true;
                                    isRatingUpdate.notifyListeners();
                                  }
                                }
                              },
                              starCount: 5,
                              color: Color(0xFFFFAB07),
                              rating:
                                  isRatingUpdate.value ? double.tryParse(store!.averageRating.toString()) ?? 0.0 : 0.0,

                              // rating: store.averageRating ?? 0.0,
                            ),
                            ReusableText(
                              text: '(${store?.totalReviews} Review)',
                              color: Color(0xFF252836),
                              fontSize: tablet.value ? 16.sp : 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        ReusableText(
                          text: 'About Us',
                          fontSize: ScreenUtil().setSp(18),
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          width: tablet.value ? 280.w : 178.w,
                          child: ReusableText(
                            text: (store?.storeDescription ?? ""),
                            maxLines: 5,
                            textAlign: TextAlign.start,
                            fontSize: tablet.value ? 16.sp : 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff000000),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: SizedBox(
                height: tablet.value ? 48.h : 36.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableButton(
                      width: tablet.value ? 240.w : 160.w,
                      boderWidth: 1.w,
                      elevation: WidgetStatePropertyAll(0),
                      customBorderRadius: BorderRadiusDirectional.only(
                        topEnd: Radius.circular(12.r),
                        bottomStart: Radius.circular(12.r),
                      ),
                      onPressed: () {
                        context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                      },
                      text: 'Direct Order',
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      textColor: AppColor.pinkText,
                      borderRadius: BorderSide.strokeAlignCenter,
                      buttonBackgroundColor: Color(0xFFFFFFFF),
                      borderSideColor: AppColor.pinkButtonShadowColor,
                    ),
                    ReusableButton(
                      boderWidth: 1.w,
                      width: tablet.value ? 240.w : 160.w,
                      customBorderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(12.r),
                        bottomEnd: Radius.circular(12.r),
                      ),
                      onPressed: () {
                        context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                      },
                      text: 'Visit Store',
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      textColor: AppColor.whiteText,
                      elevation: WidgetStatePropertyAll(0),
                      buttonBackgroundColor: Color(0xFFF603D0),
                      borderSideColor: AppColor.pinkButtonShadowColor,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
