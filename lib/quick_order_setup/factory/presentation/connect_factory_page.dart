// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

class ConnectFactoryPage extends HookWidget {
  ConnectFactoryPage();

  @override
  Widget build(BuildContext context) {
    var _next = useState<bool>(false);
    var _valitate = useState<bool>(false);
    var _addProduct = useState<String>('');
    var _productList = useState<List<String>>([]);

    final _storeIdController = useTextEditingController();
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Connect with Factory',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _next.value == false
                  ? Column(
                      children: [
                        ReusableTextField(
                          isLabelExcluded: true,
                          excludedLabelText: "Enter Store ID",
                          excludedLabelStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff000000),
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                          hintText: "Enter Store ID",
                          hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                          maxLine: 1,
                          color: AppColor.pinkButton,
                          hintStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff8C8C8C),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          boderRadius: 10.w,
                          enableBorderColor: Color(0xffE7E7F6),
                          borderWidth: 1.w,
                          controller: _storeIdController,
                          onChanged: (value) {},
                        ),
                        SizedBox(
                          height: 31.h,
                        ),
                        ReusableButton(
                          width: 148.w,
                          hight: 42.h,
                          borderRadius: 10.w,
                          isBoxDecoration: true,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          buttonBackgroundColor: AppColor.white,
                          textColor: AppColor.pinkText,
                          onPressed: () {
                            _storeIdController.text.isNotEmpty ? _valitate.value = true : _valitate.value = false;
                          },
                          text: 'Validate',
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 31.h,
                        ),
                        _valitate.value
                            ? Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                                    decoration: BoxDecoration(
                                      color: AppColor.white,
                                      borderRadius: BorderRadiusDirectional.circular(23.w),
                                      border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Center(
                                          child: ReusableImage(
                                            imageUrl:
                                                'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1703159076836.png',
                                            boxFit: BoxFit.contain,
                                            gaplessPlayback: true,
                                            width: 100.w,
                                            height: 92.h,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  ReusableText(
                                                    text: 'Store ID: ',
                                                    textStyle: TextStyle(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 16.sp,
                                                        fontFamily: AppFont.poppins,
                                                        color: Color(0xff000000)),
                                                  ),
                                                  ReusableText(
                                                    text: 'Store Name: ',
                                                    textStyle: TextStyle(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 16.sp,
                                                        fontFamily: AppFont.poppins,
                                                        color: Color(0xff000000)),
                                                  ),
                                                  ReusableText(
                                                    text: 'Location:',
                                                    textStyle: TextStyle(
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 16.sp,
                                                      fontFamily: AppFont.poppins,
                                                      color: Color(0xff000000),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  ReusableText(
                                                    text: ' C105',
                                                    textStyle: TextStyle(
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16.sp,
                                                        fontFamily: AppFont.poppins,
                                                        color: Color(0xff000000)),
                                                  ),
                                                  ReusableText(
                                                    text: 'Ganesh Store',
                                                    textStyle: TextStyle(
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16.sp,
                                                        fontFamily: AppFont.poppins,
                                                        color: Color(0xff000000)),
                                                  ),
                                                  ReusableText(
                                                    text: 'New Delhi',
                                                    textStyle: TextStyle(
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16.sp,
                                                      fontFamily: AppFont.poppins,
                                                      color: Color(0xff000000),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  ReusableButton(
                                    width: 137.w,
                                    hight: 42.h,
                                    borderRadius: 10.w,
                                    isBoxDecoration: true,
                                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                    buttonBackgroundColor: AppColor.pinkButton,
                                    textColor: AppColor.white,
                                    onPressed: () {
                                      _next.value = !_next.value;
                                      _next.notifyListeners();
                                    },
                                    text: 'Next',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp,
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              )
                            : SizedBox.shrink(),
                      ],
                    )
                  : Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadiusDirectional.circular(23.w),
                                border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Center(
                                    child: ReusableImage(
                                      imageUrl:
                                          'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1703159076836.png',
                                      boxFit: BoxFit.contain,
                                      gaplessPlayback: true,
                                      width: 100.w,
                                      height: 92.h,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: 'Store ID: ',
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16.sp,
                                                  fontFamily: AppFont.poppins,
                                                  color: Color(0xff000000)),
                                            ),
                                            ReusableText(
                                              text: 'Store Name: ',
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16.sp,
                                                  fontFamily: AppFont.poppins,
                                                  color: Color(0xff000000)),
                                            ),
                                            ReusableText(
                                              text: 'Location:',
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                color: Color(0xff000000),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: ' C105',
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16.sp,
                                                  fontFamily: AppFont.poppins,
                                                  color: Color(0xff000000)),
                                            ),
                                            ReusableText(
                                              text: 'Ganesh Store',
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16.sp,
                                                  fontFamily: AppFont.poppins,
                                                  color: Color(0xff000000)),
                                            ),
                                            ReusableText(
                                              text: 'New Delhi',
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                color: Color(0xff000000),
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            ReusableText(
                              text: "Add Product",
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 16.sp,
                            ),
                            SizedBox(height: 10.h),
                            PopOverDropDown(
                              itemMenuWidth: 340.w,
                              itemHeight: 55.w,
                              borderDecoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.w),
                                border: Border.all(
                                  width: 1.w,
                                  color: AppColor.pinkButton,
                                ),
                              ),
                              suffixIcon: Icon(
                                Icons.arrow_forward_ios,
                                size: 16.sp,
                                color: Color(0xffEE03C9),
                              ),
                              items: <String>['Shirt', 'Pant', 'Kurtis', 'Jacket', 'Tuxedo', 'Blazers', 'T-Shirt']
                                  .map((e) => PopOverMenuItem(
                                        value: e,
                                        title: e,
                                      ))
                                  .toList(),
                              selectedColor: AppColor.pinkButton,
                              selectedTextColor: Colors.white,
                              hintText: 'Add Product',
                              value: _addProduct.value,
                              hintTextStyle: TextStyle(
                                  color: Color(0xff747474),
                                  fontFamily: AppFont.poppins,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400),
                              onChange: (value) {
                                if (!_productList.value.contains(value)) {
                                  _productList.value.add(value);
                                  _addProduct.value = value;
                                  _addProduct.notifyListeners();
                                  _productList.notifyListeners();
                                }
                              },
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            _productList.value.isNotEmpty
                                ? ReusableText(
                                    text: "Product List",
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                    fontSize: 16.sp,
                                  )
                                : SizedBox.shrink(),
                            SizedBox(height: 10.h),
                            _productList.value.isNotEmpty
                                ? GridView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 8.w,
                                      mainAxisSpacing: 8.h,
                                      childAspectRatio: 2.3.w,
                                    ),
                                    itemCount: _productList.value.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.w,
                                        ),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Color(0xffCBCBCB),
                                          borderRadius: BorderRadius.circular(10.w),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                          children: [
                                            SizedBox(
                                              width: 60.w,
                                              child: ReusableText(
                                                text: _productList.value[index],
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                color: Colors.black,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                _productList.value.removeAt(index);
                                                _productList.notifyListeners();
                                              },
                                              child: Container(
                                                height: 24.h,
                                                width: 24.w,
                                                child: Icon(
                                                  Icons.close,
                                                  size: 16.sp,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                  )
                                : SizedBox.shrink(),
                            SizedBox(height: 30.h),
                          ],
                        ),
                        ReusableButton(
                          width: 137.w,
                          hight: 42.h,
                          borderRadius: 10.w,
                          isBoxDecoration: true,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          buttonBackgroundColor: AppColor.pinkButton,
                          textColor: AppColor.white,
                          onPressed: () {
                            _sendRequestPop(context: context);
                          },
                          text: 'Send Request',
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          fontFamily: AppFont.poppins,
                        )
                      ],
                    ),
            ],
          ),
        ),
      )),
    );
  }

  void _sendRequestPop({required BuildContext context}) {
    ReusableDailog(
      context: context,
      borderRadius: 32.w,
      barrierDismiss: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 32.w,
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 30.w, vertical: 24.h),
        height: 200.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textStyle: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFont.poppins,
                  ),
                ),
                ReusableCloseIcon(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  iconColor: AppColor.pinkButton,
                  size: 18.sp,
                ),
              ],
            ),
            Center(
                child: Container(
              height: 80.w,
              width: 80.w,
              decoration: BoxDecoration(
                color: Color(0xff02B914),
                borderRadius: BorderRadiusDirectional.circular(200.w),
              ),
              child: Icon(
                Icons.done,
                size: 50.sp,
                color: Color(0xffffffff),
              ),
            )),
            SizedBox(
              height: 14.h,
            ),
            ReusableText(
              maxLines: 2,
              text: 'Your Request Send Successfully',
              color: Color(0xff000000),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    ).simple();
  }
}
