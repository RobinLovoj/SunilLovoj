import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/dotted_border/dotted_border.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/model/alteration/alteration_product_add_response.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

Future<bool> deleteAlterationProduct(BuildContext context) async {
  final result = await showDialog(
      barrierDismissible: false,
      useRootNavigator: true,
      useSafeArea: true,
      context: context,
      builder: (_) {
        return HookBuilder(builder: (context) {
          final tablet = useListenable(isTablet);
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.r),
            ),
            child: Container(
              width: 380.w,
              padding: EdgeInsets.all(24.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Delete Product",
                        fontSize: tablet.value ? 28.sp : 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                      ),
                      InkWell(
                        child: Icon(
                          AntDesign.closecircle,
                          color: AppColor.pinkButton,
                          size: tablet.value ? 28.sp : 24.sp,
                        ),
                        onTap: () {
                          context.pop(false);
                        },
                      )
                    ],
                  ),
                  SizedBox(height: 20.h),
                  ReusableText(
                    text: "Are you sure you want to delete this Product?",
                    fontFamily: AppFont.poppins,
                    fontSize: tablet.value ? 20.sp : 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff242424),
                    maxLines: 5,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(
                        child: ReusableButton(
                          onPressed: () {
                            context.pop(false);
                          },
                          text: "No",
                          fontSize: tablet.value ? 18.sp : 14.sp,
                          buttonBackgroundColor: Colors.white,
                          borderSideColor: AppColor.pinkButton,
                          textColor: AppColor.pinkButton,
                          hight: 40.h,
                          borderRadius: 12.r,
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Expanded(
                        child: ReusableButton(
                          onPressed: () {
                            context.pop(true);
                          },
                          text: "Yes",
                          fontSize: tablet.value ? 18.sp : 14.sp,
                          hight: 40.h,
                          borderRadius: 12.r,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
      });
  return result;
}

class AlterationAdddDialog with ValidationMixin {
  BuildContext context;
  Function(AlterationProductCategory value) onSave;

  AlterationAdddDialog(
    this.context, {
    required this.onSave,
  });

  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: false,
      useRootNavigator: true,
      useSafeArea: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<AlterationProductCategory>(
            AlterationProductCategory(
              frontImages: [],
              backImages: [],
              productName: '',
            ),
          );
          final tablet = useListenable(isTablet);

          return Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
            ),
            child: SingleChildScrollView(
              child: Container(
                width: ScreenUtil().setWidth(354),
                height: ScreenUtil().setHeight(610),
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
                      _buildHeader(context, tablet.value),
                      ReusableTextField(
                        textFormFiledHeight: 52.h,
                        isLabelExcluded: true,
                        excludedLabelText: "Product Name",
                        excludedLabelStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        boderRadius: 15.r,
                        hintStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        textStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        hintText: "Enter Product Name",
                        hintColor: Color(0xff747474),
                        focusedBorderColor: AppColor.pinkButton,
                        color: Colors.black.withValues(alpha: 0.3),
                        onChanged: (value) {
                          _form.value.productName = value;
                          _form.notifyListeners();
                        },
                      ),
                      SizedBox(height: 10.h),
                      _buildImageUploadSection(
                        context,
                        isFront: true,
                        isTalet: tablet.value,
                        images: _form.value.frontImages,
                        title: "Front",
                        onAdd: (type, image) {
                          _form.value.frontImages.add(image);
                          _form.notifyListeners();
                        },
                        onRemove: (rIndex) {
                          _form.value.frontImages.removeAt(rIndex);
                          _form.notifyListeners();
                        },
                      ),
                      SizedBox(height: 20.h),
                      _buildImageUploadSection(
                        context,
                        isFront: false,
                        isTalet: tablet.value,
                        images: _form.value.backImages,
                        title: "Back",
                        onAdd: (type, image) {
                          _form.value.backImages.add(image);
                          _form.notifyListeners();
                        },
                        onRemove: (rIndex) {
                          _form.value.backImages.removeAt(rIndex);
                          _form.notifyListeners();
                        },
                      ),
                      SizedBox(height: 20.h),
                      Align(
                        alignment: Alignment.center,
                        child: ReusableButton(
                          isBoxDecoration: false,
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          onPressed: () {
                            if (_form.value.productName!.isNotEmpty &&
                                (_form.value.frontImages.isNotEmpty || _form.value.backImages.isNotEmpty)) {
                              onSave(_form.value);
                              context.pop();
                            }
                          },
                          width: tablet.value ? 160.w : 137.w,
                          text: 'Add',
                          borderRadius: 12.r,
                          fontSize: tablet.value ? 20.sp : 16.sp,
                          style: TextStyle(
                            color: AppColor.pinkText,
                            fontFamily: AppFont.poppins,
                            fontSize: tablet.value ? 20.sp : 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          buttonBackgroundColor:
                              (_form.value.frontImages.isNotEmpty || _form.value.backImages.isNotEmpty) &&
                                      _form.value.productName!.isNotEmpty
                                  ? AppColor.pinkButton
                                  : Colors.grey.withAlpha(90),
                          textColor: Colors.white,
                          borderSideColor: (_form.value.frontImages.isNotEmpty || _form.value.backImages.isNotEmpty) &&
                                  _form.value.productName!.isNotEmpty
                              ? AppColor.pinkButton
                              : Colors.grey.withValues(alpha: 0.4),
                        ),
                      ),
                      SizedBox(height: 10.h),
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

  Widget _buildHeader(BuildContext context, bool isTablet) {
    return Container(
      height: 35.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ReusableText(
            text: 'Add New Product',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textStyle: TextStyle(
              fontSize: isTablet ? 24.sp : 18.sp,
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontFamily: AppFont.poppins,
            ),
          ),
          ReusableCloseIcon(
            onTap: () {
              context.pop();
            },
            iconColor: AppColor.pinkButton,
            size: isTablet ? 24.sp : 18.sp,
          ),
        ],
      ),
    );
  }

  Widget _buildImageUploadSection(
    BuildContext context, {
    required bool isFront,
    required List<String> images,
    required String title,
    required Function(int index) onRemove,
    required Function(String type, String image) onAdd,
    bool isTalet = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textStyle: TextStyle(
            fontSize: isTalet ? 20.sp : 16.sp,
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontFamily: AppFont.poppins,
          ),
        ),
        SizedBox(height: 5.h),
        Container(
          height: 95.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              ...images.map(
                (image) => Container(
                    margin: EdgeInsets.only(right: 10.w),
                    height: isTalet ? 125.h : 95.h,
                    width: isTalet ? 120.w : 90.w,
                    alignment: Alignment.topRight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.w),
                      border: Border.all(
                        width: 0.8.w,
                        color: Colors.black.withValues(alpha: 0.20),
                      ),
                      image: image.isNotEmpty
                          ? DecorationImage(
                              fit: BoxFit.cover,
                              image: CachedNetworkImageProvider(image),
                            )
                          : null,
                    ),
                    child: SizedBox(
                      width: 24.w,
                      child: ReusableCloseIcon(
                        onTap: () {
                          int i = images.indexOf(image);
                          onRemove(i);
                        },
                      ),
                    )),
              ),
              GestureDetector(
                onTap: () {
                  ReusableImagePicker().imagePicker(context: context).then((file) async {
                    if (file != null) {
                      DioClient dio = sl<DioClient>();
                      FormData body = FormData();
                      body.files.add(
                        MapEntry(
                          'adminFabricsImage',
                          await MultipartFile.fromFile(
                            file,
                            contentType: MediaType('image', 'jpeg'),
                          ),
                        ),
                      );
                      await dio.post(ApiUrls.universalImageUpload, bodyData: body).then((res) {
                        onAdd(title, res.data['Images'][0]['adminFabricsImage'][0][0]);
                      }).catchError((e) {
                        ReusableSnackbar(
                          message: 'Something went wrong While Uploading Design $e',
                          isDefault: false,
                          isError: true,
                        ).showSnackMessage();
                        debugPrint("Error Upload File dsad");
                      });
                    }
                  });
                },
                child: DottedBorder(
                  color: Color(0xffF603D0),
                  strokeWidth: 1.5.w,
                  borderType: BorderType.RRect,
                  radius: Radius.circular(10.r),
                  dashPattern: [2],
                  child: Container(
                    height: isTalet ? 125.h : 95.h,
                    width: isTalet ? 120.w : 90.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 30.h,
                          width: 30.w,
                          child: Icon(
                            SimpleLineIcons.cloud_upload,
                            color: AppColor.pinkButton,
                            size: 24.sp,
                          ),
                        ),
                        ReusableText(
                          text: 'Add',
                          fontSize: isTalet ? 24.sp : 18.sp,
                          textAlign: TextAlign.center,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          color: AppColor.pinkButton,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
