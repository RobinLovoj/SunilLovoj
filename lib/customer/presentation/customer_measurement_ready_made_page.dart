// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import '../../../app/app_bar/reusable_appbar.dart';
import '../../../app/app_font/app_font.dart';
import '../../../app/app_svg_images/svg_images.dart';

class CustomerMeasurementReadyMadePage extends HookWidget {
  CustomerMeasurementReadyMadePage({super.key});

  @override
  Widget build(BuildContext context) {
    var _selectedSizes = useState<Map<int, String>>({});
    var _items = useState<List<int>>([]);
    void _addItem() {
      int newIndex = _items.value.length;
      _items.value.add(newIndex);
      _items.notifyListeners();
      _selectedSizes.value[newIndex] = "";
      _selectedSizes.notifyListeners();
    }

    void _removeItem(int index) {
      _items.value.removeAt(index);
      _items.notifyListeners();
    }

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Customer/Meas../ Ready',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    border: Border.all(width: 1, color: Color(0xffE8E6EA)),
                    borderRadius: BorderRadius.circular(15)),
                margin: EdgeInsets.symmetric(vertical: 21.h),
                height: 58.h,
                width: 342.w,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 31.w),
                      child: ReusableText(
                        text: 'Search product name',
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF8C8C8C),
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () => _addItem(),
                      child: Icon(
                        Icons.add,
                        color: Color(0xffF603D0),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                  ],
                ),
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _items.value.length,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: EdgeInsets.all(14),
                    height: 180.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: Color(0xffABABAB),
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 96.w,
                              height: 39.h,
                              child: ReusableButton(
                                onPressed: () {},
                                text: 'Shirt',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                textColor: AppColor.whiteText,
                                borderSideColor: Color(0xffFFAB07),
                                buttonBackgroundColor: Color(0xffFFAB07),
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xffE8E6EA),
                                  width: 1.w,
                                ),
                                borderRadius: BorderRadius.all(Radius.circular(15)),
                              ),
                              width: 52.w,
                              height: 52.h,
                              child: GestureDetector(
                                onTap: () => _removeItem(index),
                                child: ReusableSvg(
                                  imageName: SvgImages.delete,
                                  fit: BoxFit.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: ReusableText(
                            text: 'Select Your size',
                            textStyle: TextStyle(color: Color(0xff000000), fontSize: 18.sp, fontWeight: FontWeight.w700),
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'XS';
                                _selectedSizes.notifyListeners();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    // color: Colors.red,
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'XS' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: GestureDetector(
                                    // onTap: () {
                                    //   setState(() {
                                    //    _selectedSizes[index] = 'XS';
                                    //   });
                                    // },
                                    child: ReusableText(
                                      text: 'XS',
                                      textStyle: TextStyle(
                                          color: _selectedSizes.value[index] == 'XS' ? Colors.white : Color(0xff888888),
                                          // color: Color(0xff888888),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600),
                                      fontFamily: AppFont.poppins,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'S';
                                _selectedSizes.notifyListeners();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'S' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: GestureDetector(
                                    // onTap: () {
                                    //   setState(() {
                                    //    _selectedSizes[index] = 'S';
                                    //   });
                                    // },
                                    child: ReusableText(
                                      text: 'S',
                                      textStyle: TextStyle(
                                          color: _selectedSizes.value[index] == 'S' ? Colors.white : Color(0xff888888),
                                          // color: Color(0xff888888),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600),
                                      fontFamily: AppFont.poppins,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'M';
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'M' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: GestureDetector(
                                    child: ReusableText(
                                      text: 'M',
                                      textStyle:
                                          TextStyle(color: _selectedSizes.value[index] == 'M' ? Colors.white : Color(0xff888888), fontSize: 14.sp, fontWeight: FontWeight.w600),
                                      fontFamily: AppFont.poppins,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'L';
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'L' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: ReusableText(
                                    text: 'L',
                                    textStyle: TextStyle(
                                        color: _selectedSizes.value[index] == 'L' ? Colors.white : Color(0xff888888),
                                        // color: Color(0xff888888),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    fontFamily: AppFont.poppins,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'XL';
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'XL' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: ReusableText(
                                    text: 'XL',
                                    textStyle: TextStyle(
                                        color: _selectedSizes.value[index] == 'XL' ? Colors.white : Color(0xff888888),
                                        // color: Color(0xff888888),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    fontFamily: AppFont.poppins,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'XXL';
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'XXL' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: ReusableText(
                                    text: '2XL',
                                    textStyle: TextStyle(
                                        color: _selectedSizes.value[index] == 'XXL' ? Colors.white : Color(0xff888888),
                                        // color: Color(0xff888888),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    fontFamily: AppFont.poppins,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _selectedSizes.value[index] = 'XXXL';
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffDDDDDD),
                                    width: 1.w,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30)),
                                  color: _selectedSizes.value[index] == 'XXXL' ? AppColor.pinkAuthBackground : Colors.white,
                                ),
                                width: 41.w,
                                height: 41.h,
                                child: Center(
                                  child: ReusableText(
                                    text: '3XL',
                                    textStyle: TextStyle(
                                        color: _selectedSizes.value[index] == 'XXXL' ? Colors.white : Color(0xff888888),
                                        // color: Color(0xff888888),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    fontFamily: AppFont.poppins,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: 10.h);
                },
              ),
              SizedBox(
                height: 20.h,
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 130.w,
                          height: 52.h,
                          child: ReusableButton(
                            onPressed: () async {},
                            text: 'Save',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.pinkText,
                            borderSideColor: AppColor.pinkText,
                            buttonBackgroundColor: AppColor.whiteText,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 32.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableButton(
                          width: 161.w,
                          hight: 52.h,
                          onPressed: () {},
                          text: 'Incomplete',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          fontFamily: AppFont.poppins,
                          borderSideColor: AppColor.pinkButtonShadowColor,
                          buttonBackgroundColor: AppColor.whiteText,
                        ),
                        ReusableButton(
                          isBoxDecoration: true,
                          width: 161.w,
                          hight: 52.h,
                          onPressed: () {},
                          text: 'Complete',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.whiteText,
                          borderSideColor: AppColor.pinkButtonShadowColor,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
