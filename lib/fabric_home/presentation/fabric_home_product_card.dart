import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/app_rating.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_like_button/reusable_likebutton.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class FabricHomePageProductCard extends HookWidget {
  final StoreModel? store;
  final int index;
  FabricHomePageProductCard({
    super.key,
    this.store,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var isRatingUpdate = useState<bool>(false);
    var isLiked = useState<bool>(false);
    var totalLike = useState<int>(0);

    String imageBaseUrl = 'https://lovojs3.s3.ap-south-1.amazonaws.com/homepage/';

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
            25.r,
          ),
          border: Border.all(
            color: AppColor.pinkButtonShadowColor,
            width: 1.w,
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 60,
              color: Color.fromARGB(5, 0, 0, 0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: ScreenUtil().setHeight(20),
            ),
            Padding(
              padding: EdgeInsets.only(left: constraints.minWidth * 0.04),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: ScreenUtil().setWidth(114),
                    child: (store?.makingProductList?.isEmpty ?? false)
                        ? Padding(
                            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(5)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  child: ReusableImage(
                                    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                    height: ScreenUtil().setHeight(114),
                                    width: ScreenUtil().setWidth(114),
                                    boxFit: BoxFit.cover,
                                    borderRadius: BorderRadius.circular(10),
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
                                          width: 50.w,
                                          height: 50.w,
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
                                    debugPrint(
                                        "Image--> ${"$imageBaseUrl${store?.makingProductList?[0].toLowerCase().replaceAll(" ", "")}.png"}");
                                    // GoRouter.of(context).push(
                                    //     '${AppRouteName.shopProductRoute}?dashNumber=${store?.fabImages?[0].fabDashNumber}&storeNumber=${store?.storeNumber}&id=${store?.fabImages?[0].id}');
                                  },
                                  child: ReusableImage(
                                    imageUrl:
                                        "$imageBaseUrl${store?.makingProductList?[0].toLowerCase().replaceAll(" ", "")}.png",
                                    height: ScreenUtil().setHeight(114),
                                    width: ScreenUtil().setWidth(114),
                                    boxFit: BoxFit.cover,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 8.0.h, bottom: 5.h),
                                  child: SizedBox(
                                    height: 120.h,
                                    child: (store?.makingProductList?.isEmpty ?? false)
                                        ? Center(
                                            child: Padding(
                                            padding: EdgeInsets.only(top: 200.h),
                                            child: ReusableText(text: 'No Products on Store'),
                                          ))
                                        : GridView.builder(
                                            padding: EdgeInsets.zero,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              childAspectRatio: 1,
                                              crossAxisSpacing: 10,
                                              mainAxisSpacing: 10,
                                            ),
                                            shrinkWrap: true,
                                            itemCount: (store?.makingProductList != null
                                                ? store!.makingProductList!.length > 5
                                                    ? 4
                                                    : store!.makingProductList!.length
                                                : 0),
                                            physics: NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return index < (store!.makingProductList!.length - 1)
                                                  ? InkWell(
                                                      onTap: () {
                                                        debugPrint(
                                                            "Image--> ${"$imageBaseUrl${store?.makingProductList?[index + 1].toLowerCase().replaceAll(" ", "")}.png"}");
                                                        // GoRouter.of(context).push(
                                                        //   '${AppRouteName.shopProductRoute}?dashNumber=${store?.fabImages?[index + 1].fabDashNumber}&storeNumber=${store?.storeNumber}&id=${store?.fabImages?[index + 1].id}',
                                                        // );
                                                      },
                                                      child: ReusableImage(
                                                        width: 50.w,
                                                        height: 50.w,
                                                        boxFit: BoxFit.cover,
                                                        imageUrl:
                                                            "$imageBaseUrl${store?.makingProductList?[index + 1].toLowerCase().replaceAll(" ", "")}.png",
                                                      ),
                                                    )
                                                  : SizedBox.shrink();
                                            }),
                                  ),
                                ),
                                store?.makingProductList != null && store!.makingProductList!.length > 4
                                    ? InkWell(
                                        onTap: () {
                                          // context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                                        },
                                        child: ReusableText(
                                          text: '+ More',
                                          color: AppColor.pinkText,
                                          fontSize: ScreenUtil().setSp(14),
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
                    width: ScreenUtil().setWidth(178),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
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
                                  size: 18.sp,
                                ),
                                onPressed: () async {
                                  // AppsFlyerLink().createShareLink('?deffer=VSTR${store?.storeNumber}',
                                  //     shareMessage:
                                  //         "${store?.name} ${store?.storeDescription ?? AppConstData.defaultDescription}",
                                  //     shareSubject:
                                  //         "Check Out This Amazing Store `${store?.name}` I Found on Lovoj Business.");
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
                                fontSize: 17.sp,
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
                              fontSize: 16.sp,
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            ReusableText(
                              text: "${store?.storeNumber}",
                              color: Color(0xFF252836),
                              overflow: TextOverflow.ellipsis,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        ReusableText(
                          text: '${DateFormat("dd MMM hh:mm a").format(DateTime.parse(store!.createdAt!).toLocal())}',
                          color: Color(0xFF252836),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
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
                              fontSize: 11.sp,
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
                          width: 178.w,
                          child: ReusableText(
                            text: (store?.storeDescription ?? ""),
                            maxLines: 3,
                            textAlign: TextAlign.start,
                            fontSize: 12.sp,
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
              padding: EdgeInsets.only(top: ScreenUtil().setHeight(8.0)),
              child: SizedBox(
                height: ScreenUtil().setHeight(35),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableButton(
                      width: 160.w,
                      boderWidth: 1.w,
                      elevation: WidgetStatePropertyAll(0),
                      customBorderRadius: BorderRadiusDirectional.only(
                        topEnd: Radius.circular(25.r),
                        bottomStart: Radius.circular(23.r),
                      ),
                      onPressed: () {
                        // context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                      },
                      text: 'Direct Order',
                      textColor: AppColor.pinkText,
                      borderRadius: BorderSide.strokeAlignCenter,
                      buttonBackgroundColor: Color(0xFFFFFFFF),
                      borderSideColor: AppColor.pinkButtonShadowColor,
                    ),
                    ReusableButton(
                      boderWidth: 1.w,
                      width: 160.w,
                      customBorderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(25.r),
                        bottomEnd: Radius.circular(23.r),
                      ),
                      onPressed: () {
                        // context.push('${AppRouteName.visitStoreRouteName}?id=${store?.storeNumber}');
                      },
                      text: 'Visit Store',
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
