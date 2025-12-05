// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_response.dart';

class AddNewPattern {
  BuildContext context;
  Function(ProductSubcategory value) onSave;
  final String? imageitle;
  final String? lable;
  final String? hinttext;

  AddNewPattern({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.hinttext,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<ProductSubcategory>(ProductSubcategory(subCatImage: '', name: '', subCatNumber: '001'));
          return Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32))),
            child: SingleChildScrollView(
              child: Container(
                width: ScreenUtil().setWidth(354),
                height: ScreenUtil().setHeight(600),
                alignment: Alignment.topCenter,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        height: ScreenUtil().setHeight(35),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusableText(
                              text: imageitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textStyle: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                            ReusableCloseIcon(
                              size: 18.h,
                              onTap: () {
                                _form.value.subCatImage = '';
                                _form.notifyListeners();
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        width: double.maxFinite,
                        height: 257.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.w),
                          border: Border.all(
                            width: 0.8.w,
                            color: Colors.black.withValues(alpha: 0.20),
                          ),
                          image: _form.value.subCatImage != null && _form.value.subCatImage!.isNotEmpty
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: FileImage(File(
                                    _form.value.subCatImage.toString(),
                                  )),
                                )
                              : null,
                        ),
                        child: _form.value.subCatImage!.isEmpty
                            ? GestureDetector(
                                onTap: () {
                                  ReusableImagePicker().imagePicker(context: context).then(
                                    (file) {
                                      if (file != null) {
                                        _form.value.subCatImage = file;
                                        _form.notifyListeners();
                                      }
                                    },
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ReusableSvg(
                                      imageName: SvgImages.addImgIcon,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ReusableText(
                                      text: "Upload Image",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textStyle: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Stack(
                                children: [
                                  Positioned(
                                    top: 5,
                                    right: 5,
                                    child: ReusableCloseIcon(
                                      size: 18.h,
                                      onTap: () {
                                        _form.value.subCatImage = '';
                                        _form.notifyListeners();
                                      },
                                    ),
                                  )
                                ],
                              ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      ReusableTextField(
                        textFormFiledHeight: 52.h,
                        isLabelExcluded: true,
                        excludedLabelText: lable,
                        boderRadius: 15.w,
                        hintText: hinttext,
                        hintColor: Color(0xff747474),
                        focusedBorderColor: AppColor.pinkButton,
                        color: Colors.black.withValues(alpha: 0.3),
                        onChanged: (value) {
                          _form.value.name = value;
                          _form.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: ReusableButton(
                          isBoxDecoration: false,
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          onPressed: () {
                            onSave(_form.value);
                            Navigator.pop(context);
                          },
                          width: 137.w,
                          text: 'Save',
                          style: TextStyle(
                              color: AppColor.pinkText,
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600),
                          buttonBackgroundColor: _form.value.subCatImage != null && _form.value.name!.isNotEmpty
                              ? AppColor.pinkButton
                              : Colors.grey.withAlpha(90),
                          textColor: Colors.white,
                          borderSideColor: _form.value.subCatImage != null && _form.value.name!.isNotEmpty
                              ? AppColor.pinkButton
                              : Colors.grey.withValues(alpha: 0.4),
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
