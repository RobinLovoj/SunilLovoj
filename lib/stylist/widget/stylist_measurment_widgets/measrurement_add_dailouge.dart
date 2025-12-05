import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';

class StylistMeasurmentDailouge {
  BuildContext context;
  Function(QuickMeasurementsList value) onSave;
  final String? imageitle;
  final String? lable;
  final String? hinttext;
  final bool isMeasurement;
  StylistMeasurmentDailouge({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.hinttext,
    this.isMeasurement = false,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<QuickMeasurementsList>(QuickMeasurementsList(image: '', title: ''));
          var _isLoading = useState<bool>(false);
          return Dialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: 10.w,
            ),
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                ScreenUtil().setWidth(32),
              ),
            ),
            child: SingleChildScrollView(
              child: Container(
                width: ScreenUtil().setWidth(354),
                height: ScreenUtil().setHeight(555),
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
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                child: ClipRRect(
                                  child: Icon(
                                    MaterialIcons.cancel,
                                    color: AppColor.pinkButton,
                                    size: 24.w,
                                  ),
                                ),
                              ),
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
                          image: _form.value.image!.isNotEmpty
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: CachedNetworkImageProvider(
                                    _form.value.image.toString(),
                                  ),
                                )
                              : null,
                        ),
                        child: _isLoading.value
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: AppColor.pinkButton,
                                ),
                              )
                            : _form.value.image!.isEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      ReusableImagePicker().imagePicker(context: context).then(
                                        (file) async {
                                          if (file != null) {
                                            _isLoading.value = true;
                                            DioClient dio = sl<DioClient>();
                                            FormData videoBody = FormData();
                                            videoBody.files.add(MapEntry(
                                                "adminFabricsImage",
                                                await MultipartFile.fromFile(file,
                                                    contentType: MediaType('image', '${file.split(".").last}'))));

                                            final imageres = await dio.post(
                                              ApiUrls.universalImageUpload,
                                              bodyData: videoBody,
                                            );
                                            _isLoading.value = false;
                                            _form.value.image = imageres.data['Images'][0]['adminFabricsImage'][0][0];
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
                                          onTap: () {
                                            _form.value.image = '';
                                            _form.notifyListeners();
                                          },
                                        ),
                                      )
                                    ],
                                  ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      ReusableTextField(
                        textFormFiledHeight: 52,
                        isLabelExcluded: true,
                        excludedLabelText: lable,
                        boderRadius: 15.w,
                        hintText: hinttext,
                        hintColor: Color(0xff747474),
                        focusedBorderColor: AppColor.pinkButton,
                        color: Colors.black.withValues(alpha: 0.3),
                        onChanged: (value) {
                          _form.value.title = value;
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
                            if (!_isLoading.value && _form.value.title!.isNotEmpty && _form.value.image!.isNotEmpty) {
                              _form.value.id = 'new';
                              onSave(_form.value);
                              Navigator.pop(context);
                            }
                          },
                          width: 137.w,
                          text: 'Save',
                          style: TextStyle(
                              color: AppColor.pinkText,
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600),
                          buttonBackgroundColor:
                              (!_isLoading.value && _form.value.title!.isNotEmpty && _form.value.image!.isNotEmpty)
                                  ? AppColor.white
                                  : Colors.grey.withAlpha(90),
                          textColor:
                              (!_isLoading.value && _form.value.title!.isNotEmpty && _form.value.image!.isNotEmpty)
                                  ? AppColor.pinkText
                                  : Colors.white,
                          borderSideColor:
                              (!_isLoading.value && _form.value.title!.isNotEmpty && _form.value.image!.isNotEmpty)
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
