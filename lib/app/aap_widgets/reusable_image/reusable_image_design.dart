import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reuable_image_viewer/reusable_image_viewer.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

class ReusableImageDesign extends HookWidget {
  final bool isLoading;
  final bool isNetwork;
  final String? image;
  final String? text;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final double? height;
  final double? width;
  final double? reusableImageHeight;
  final double? reusableImageWidth;
  final VoidCallback? closeOnTap;
  final VoidCallback? onTap;
  final Function(String file)? onChanged;
  final double? imageBorderRadius;
  final double? positionedTop;
  final double? positionedRight;
  final bool? isUpload;
  final bool? uploadoption;
  final String? excludedLabelText;
  final TextStyle? excludedLabelStyle;
  final double? excludedlabelSpace;
  final bool? isLabelExcluded;
  final bool isRequired;
  final int? excludedlabelLines;
  final TextOverflow? excludedlabelOverflow;
  ReusableImageDesign({
    super.key,
    this.isLoading = false,
    this.isNetwork = false,
    this.image,
    this.text,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.closeOnTap,
    this.onTap,
    this.height,
    this.width,
    this.onChanged,
    this.reusableImageHeight,
    this.reusableImageWidth,
    this.imageBorderRadius,
    this.positionedTop,
    this.positionedRight,
    this.isUpload,
    this.uploadoption,
    this.excludedLabelText,
    this.excludedLabelStyle,
    this.excludedlabelSpace,
    this.isLabelExcluded = false,
    this.isRequired = false,
    this.excludedlabelLines,
    this.excludedlabelOverflow,
  });

  @override
  Widget build(BuildContext context) {
    var _imageUpload = useState<String>('');

    useEffect(() {
      if (image != null && image!.trim().isNotEmpty && image.toString() != 'No' && image.toString() != 'null') {
        _imageUpload.value = image ?? '';
      } else {
        _imageUpload.value = '';
      }
      return () {};
    }, [image]);
    return Column(
      children: [
        isLabelExcluded == true
            ? Row(
                children: [
                  ReusableText(
                    text: excludedLabelText ?? "",
                    maxLines: excludedlabelLines ?? 2,
                    overflow: excludedlabelOverflow ?? TextOverflow.ellipsis,
                    textStyle: excludedLabelStyle ??
                        TextStyle(
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                  ),
                  isRequired
                      ? ReusableText(
                          text: "*",
                          textStyle: TextStyle(
                            fontSize: ScreenUtil().setSp(14),
                            color: Color(0xffc80404),
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              )
            : SizedBox.shrink(),
        isLabelExcluded == true
            ? SizedBox(
                height: excludedlabelSpace ?? ScreenUtil().setHeight(10),
              )
            : SizedBox.shrink(),
        Container(
          height: height ?? 150.h,
          width: width ?? double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(borderRadius ?? 6.r),
            ),
            border: Border.all(
              width: borderWidth ?? 1.w,
              color: borderColor ?? Color(0xffA4A4A4),
            ),
          ),
          child: isLoading
              ? Center(
                  child: ReusableCircularProgress.circularProgressIndicator(),
                )
              : Container(
                  child: _imageUpload.value.isEmpty && _imageUpload.value != "No" && _imageUpload.value != 'null'
                      ? Center(
                          child: GestureDetector(
                            onTap: () {
                              ReusableImagePicker().imagePicker(context: context).then((file) {
                                if (file != null) {
                                  _imageUpload.value = file;
                                  if (onChanged != null) {
                                    onChanged!(file);
                                  }
                                }
                              });
                            },
                            child: uploadoption ?? isUpload == false
                                ? Container(
                                    height: 40.h,
                                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                                    decoration: BoxDecoration(
                                      color: Color(0xfffddef8),
                                      borderRadius: BorderRadius.circular(7.w),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.add,
                                          color: Colors.black,
                                          size: 10.sp,
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        ReusableText(
                                          text: text,
                                          textAlign: TextAlign.center,
                                          textStyle: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: AppFont.manrope,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ReusableSvg(
                                        imageName: SvgImages.camera,
                                        fit: BoxFit.none,
                                      ),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      ReusableText(
                                        text: text,
                                        color: Color(0xff636363),
                                        fontFamily: AppFont.roboto,
                                        fontSize: 14.sp,
                                      ),
                                    ],
                                  ),
                          ),
                        )
                      : Stack(
                          children: [
                            GestureDetector(
                              onTap: onTap ??
                                  () {
                                    if (_imageUpload.value != 'null' &&
                                        _imageUpload.value.isNotEmpty &&
                                        _imageUpload.value != 'No') {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ReusableImageView(image: _imageUpload.value, isNetwork: isNetwork),
                                          ));
                                    }
                                  },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(imageBorderRadius ?? 6.w),
                                child: ReusableImage(
                                  imagePath: _imageUpload.value,
                                  imageUrl: _imageUpload.value,
                                  reusableImageType: isNetwork ? ReusableImageType.Network : ReusableImageType.File,
                                  boxFit: BoxFit.cover,
                                  width: reusableImageWidth ?? double.maxFinite,
                                  height: reusableImageHeight ?? 246.h,
                                ),
                              ),
                            ),
                            Positioned(
                              top: positionedTop ?? 5,
                              right: positionedRight ?? 5,
                              child: ReusableCloseIcon(
                                  onTap: closeOnTap ??
                                      () {
                                        _imageUpload.value = '';
                                        _imageUpload.notifyListeners();
                                      }),
                            ),
                          ],
                        ),
                ),
        ),
      ],
    );
  }
}
