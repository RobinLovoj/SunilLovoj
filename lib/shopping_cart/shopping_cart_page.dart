import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';

class ShoppingCartPage extends StatelessWidget {
  ShoppingCartPage();
  final ValueNotifier<bool> isVisibility = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: "Cart",
          textStyle: TextStyle(
            fontSize: 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        // ReusableSvg(
        //   imageName: SvgImages.shoppingCartIcon,
        //   onTap: () {},
        // ),
      ),
      body: SingleChildScrollView(
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (_, productState) {
            return productState.when(
              initial: () => Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 40.h),
                    Lottie.asset('assets/json/cart_empty_animation.json'),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ReusableText(
                          text: '',
                          fontFamily: AppFont.poppins,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.pinkText,
                        ),
                        ReusableText(
                          text: '',
                          fontFamily: AppFont.poppins,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w300,
                          color: AppColor.pinkText,
                        ),
                      ],
                    ),
                    SizedBox(height: 25.h),
                    ReusableButton(
                      hight: 47.h,
                      onPressed: () {
                        context.pop();
                      },
                      text: "Continue Shopping",
                    ),
                  ],
                ),
              ),
              add: (cartProduct, apiStatusEnum) {
                return (cartProduct?.isEmpty ?? false)
                    ? Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 40.h),
                            Lottie.asset('assets/json/cart_empty_animation.json'),
                            SizedBox(height: 8.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ReusableText(
                                  text: '',
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.pinkText,
                                ),
                                ReusableText(
                                  text: '',
                                  fontFamily: AppFont.poppins,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w300,
                                  color: AppColor.pinkText,
                                ),
                              ],
                            ),
                            SizedBox(height: 25.h),
                            ReusableButton(
                              hight: 47.h,
                              onPressed: () {
                                context.pop();
                              },
                              text: "Continue Shopping",
                            ),
                          ],
                        ),
                      )
                    // Center(
                    //     child: ReusableText(
                    //       text: 'Add Some Product',
                    //     ),
                    //   )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                            child: Container(
                              margin: EdgeInsets.only(top: 24.h, bottom: 24.h),
                              child: ReusableText(
                                text: 'Shopping cart',
                                fontSize: 32.sp,
                                fontWeight: FontWeight.w700,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff272728),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: ListView.separated(
                                separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: cartProduct!.length,
                                itemBuilder: (context, index) {
                                  log('messagemefmsd ${cartProduct[index].fabricImage}');
                                  return Container(
                                    padding: EdgeInsets.all(24.w),
                                    width: 335.w,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadiusDirectional.circular(
                                          32,
                                        ),
                                        border: Border.all(color: Color(0xffE0E0E0), width: 1),
                                        boxShadow: [
                                          BoxShadow(
                                            offset: Offset(0, 4),
                                            color: Color.fromARGB(0, 0, 60, 0),
                                          )
                                        ]),
                                    child: Stack(
                                      children: [
                                        Positioned(
                                            top: 0,
                                            right: 0,
                                            child: ReusableSvg(
                                              height: 24,
                                              width: 24,
                                              fit: BoxFit.fitHeight,
                                              imageName: SvgImages.delete,
                                              onTap: () {
                                                BlocProvider.of<ProductCubit>(context).remove(cartProduct: index);
                                              },
                                            )),
                                        Column(
                                          children: [
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    ReusableImage(
                                                      reusableImageType: ReusableImageType.Network,
                                                      imageUrl: cartProduct[index].fabricImage,
                                                      height: 126.h,
                                                      width: 104.w,
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    SizedBox(
                                                      width: 16.w,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        ReusableText(
                                                          text: cartProduct[index].productName,
                                                          color: Color(0xFF000000),
                                                          fontSize: 18.sp,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                        SizedBox(
                                                          height: 8.h,
                                                        ),
                                                        ReusableText(
                                                          text: 'Store Number-${cartProduct[index].storeNumber}',
                                                          color: Color(0xFF666666),
                                                          fontSize: 11.sp,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                ReusableText(
                                                  text: "${cartProduct[index].rolls} Roll",
                                                  color: Color(0xFF000000),
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: AppFont.poppins,
                                                ),
                                                ReusableText(
                                                  text: '₹ ${cartProduct[index].price}',
                                                  color: Color(0xFF000000),
                                                  fontSize: 20.sp,
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: AppFont.poppins,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 24.h,
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: ReusableButton(
                                                      isBoxDecoration: false,
                                                      hight: 48.h,
                                                      onPressed: () {},
                                                      text: 'Edit',
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w600,
                                                      textColor: AppColor.pinkText,
                                                      buttonBackgroundColor: Color(0xFFFFFFFF),
                                                      borderSideColor: Color(0xffF603D0),
                                                      boderWidth: 1),
                                                ),
                                                SizedBox(
                                                  width: 8.w,
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: ReusableButton(
                                                      hight: 48.h,
                                                      onPressed: () {
                                                        GoRouter.maybeOf(context)?.push(AppRouteName.saveForLaterPage);
                                                      },
                                                      text: 'Save for later',
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w600,
                                                      textColor: AppColor.pinkText,
                                                      buttonBackgroundColor: Color(0xFFFFFFFF),
                                                      borderSideColor: Color(0xffF603D0),
                                                      boderWidth: 1),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 58.w),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: 'Subtotal',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    ReusableText(
                                      text: '₹ ${cartProduct.sumBy((element) => int.tryParse(element.price) ?? 0)}',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: 'Delivery Charges',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    ReusableText(
                                      text: '₹ 90',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: 'GST @5% ',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    ReusableText(
                                      text: '₹ 22.50',
                                      color: Color(0xFF272728),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 18.h,
                          ),
                          Padding(
                            padding: EdgeInsets.all(5.0),
                            child: LayoutBuilder(
                              builder: (BuildContext context, BoxConstraints constraints) {
                                final boxWidth = constraints.constrainWidth();
                                const dashWidth = 3.0;
                                final dashHeight = 1.h;
                                final dashCount = (boxWidth / (2 * dashWidth)).floor();
                                return Flex(
                                  children: List.generate(dashCount, (_) {
                                    return Container(
                                      width: dashWidth,
                                      height: dashHeight,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(color: Color(0xff8C8C8C)),
                                      ),
                                    );
                                  }),
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  direction: Axis.horizontal,
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 20.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: 'Total',
                                  color: Color(0xFF000000),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                ),
                                ReusableText(
                                  text: '₹ ${cartProduct.sumBy((element) => int.tryParse(element.price) ?? 0)}',
                                  color: Color(0xFF000000),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: AppFont.poppins,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          ValueListenableBuilder(
                              valueListenable: isVisibility,
                              builder: (_, value, __) {
                                return ReusableButton(
                                  isBoxDecoration: isVisibility.value,
                                  isLoading: value,

                                  onPressed: () {
                                    GoRouter.maybeOf(context)?.push(AppRouteName.shoppingAddress);
                                  },
                                  // onPressed: () async {
                                  //   isVisibility.value = true;
                                  //   isVisibility.value =
                                  //       await InAppRozarPay(context: context)
                                  //           .rozarPayCall(
                                  //               email: context
                                  //                   .read<GlobalDataCubit>()
                                  //                   .loginModel!
                                  //                   .user!
                                  //                   .mobileNumber
                                  //                   .toString(),
                                  //               price: cartProduct
                                  //                   .sumBy((element) =>
                                  //                       int.tryParse(
                                  //                           element.price)!)
                                  //                   .toInt(),
                                  //               phoneNumber: context
                                  //                   .read<GlobalDataCubit>()
                                  //                   .loginModel!
                                  //                   .user!
                                  //                   .mobileNumber
                                  //                   .toString());
                                  // },
                                  text: 'Checkout',
                                  textColor: AppColor.whiteText,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: AppFont.poppins,
                                );
                              })
                        ],
                      );
              },
            );
          },
        ),
      ),
    );
  }
}

class ShoppingLoading extends ValueNotifier<bool> {
  ShoppingLoading(this.isLoading) : super(false);
  bool isLoading;
  data({required bool data}) {
    isLoading = data;
    log(isLoading.toString());
    notifyListeners();
  }
}
