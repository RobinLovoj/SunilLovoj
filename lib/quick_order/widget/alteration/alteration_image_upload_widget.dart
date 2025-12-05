import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/quick_order/widget/alteration/upload_image_container.dart';
import 'package:lovoj/app/aap_widgets/dotted_border/dotted_border.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DesignImageListWidget extends HookWidget {
  final String title;
  final Function(int index) onRemove;
  final Function(String side, String file) onAdd;
  final List<String> list;
  const DesignImageListWidget({
    required this.title,
    required this.onRemove,
    required this.list,
    required this.onAdd,
    Key? key,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    Widget buildDottedBorder({required String text, required String type}) {
      return GestureDetector(
        onTap: () {
          debugPrint("Selected Type $type");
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
                onAdd(type, res.data['Images'][0]['adminFabricsImage'][0][0]);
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
            height: tablet.value ? 90.h : 75.h,
            width: tablet.value ? 120.w : 90.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    height: tablet.value ? 40.h : 30.h,
                    width: tablet.value ? 40.w : 30.w,
                    child: Icon(
                      SimpleLineIcons.cloud_upload,
                      color: AppColor.pinkButton,
                      size: tablet.value ? 28.sp : 24.sp,
                    )),
                SizedBox(
                  height: 25.h,
                ),
                Row(
                  children: [
                    ReusableText(
                      text: text,
                      fontSize: tablet.value ? 24.sp : 18.sp,
                      textAlign: TextAlign.center,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      color: AppColor.pinkText,
                    ),
                  ],
                ),
                SizedBox(
                  height: 15.h,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: ReusableText(
            text: title,
            fontSize: tablet.value ? 20.sp : 16.sp,
            textAlign: TextAlign.start,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
            maxLines: 1,
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: list.isNotEmpty
              ? SizedBox(
                  height: 87.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          UploadedDesignImageContainer(
                            imageSrc: list[index],
                            onRemove: () {
                              onRemove(index);
                            },
                          ),
                          SizedBox(
                            width: 12.w,
                          ),
                          index == list.length - 1 ? buildDottedBorder(text: 'Add', type: title) : SizedBox.shrink(),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      width: 10.w,
                    ),
                  ),
                )
              : SizedBox(
                  width: double.maxFinite,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: buildDottedBorder(text: 'Add', type: title),
                  ),
                ),
        ),
      ],
    );
  }
}
