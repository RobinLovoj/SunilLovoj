import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_audio_player/reusable_audio_player.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/master_tailor/model/master_tailor_task_response_model.dart';

class MasterTailorMeasurementPage extends HookWidget {
  final Data item;
  const MasterTailorMeasurementPage({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      debugPrint("MasterTailorMeasurementPage --> ${item.toJson()}");
      return null;
    }, []);
    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 38.h,
                    width: (item.name?.length ?? 0) > 10 ? 160.w : 92.w,
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.w),
                        color: Color(0xffFFAB07),
                        border: Border.all(width: 1.w, color: Color(0xffFFAB07))),
                    child: Center(
                      child: ReusableText(
                        text: item.name,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColor.whiteText,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              item.mesurments != null && item.mesurments!.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Custom Measurements",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                            height: 10.h,
                          ),
                          itemCount: item.mesurments != null && item.mesurments!.isNotEmpty
                              ? (item.mesurments?.length ?? 0)
                              : 0,
                          addAutomaticKeepAlives: false,
                          addRepaintBoundaries: false,
                          physics: BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return HookBuilder(
                              builder: (context) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ReusableText(
                                      text: item.mesurments![index].mesurmentName ?? '',
                                      color: Color(0xff252836),
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Card(
                                          margin: EdgeInsets.only(top: 13),
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16.w),
                                            side: BorderSide(
                                              color: Color(0xffc1c5d6),
                                              width: 1.w,
                                            ),
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              final imageUrl = item.mesurments![index].mesurmentImage ?? '';
                                              displayLargeImage(
                                                context,
                                                path: imageUrl,
                                                imageType: ReusableImageType.Network,
                                              );
                                            },
                                            child: ReusableImage(
                                              imageUrl: item.mesurments![index].mesurmentImage ?? '',
                                              reusableImageType: ReusableImageType.Network,
                                              height: 79.w,
                                              width: 79.w,
                                              boxFit: BoxFit.cover,
                                              borderRadius: BorderRadius.circular(16.w),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 4.5.w,
                                        ),
                                        Container(
                                          height: 42.h,
                                          width: 60.w,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(4.w),
                                            border: Border.all(
                                              color: Color.fromARGB(30, 0, 0, 0),
                                            ),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: item.mesurments![index].size ?? 'Size',
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w500,
                                              color: item.mesurments![index].size != null &&
                                                      item.mesurments![index].size!.isNotEmpty
                                                  ? AppColor.black
                                                  : Colors.grey[300],
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 4.5.w,
                                        ),
                                        Container(
                                          height: 42.h,
                                          width: 60.w,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(4.w),
                                            border: Border.all(
                                              color: Color.fromARGB(30, 0, 0, 0),
                                            ),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: item.mesurments![index].alt1 ?? 'alt1',
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w500,
                                              color: item.mesurments![index].alt1 != null &&
                                                      item.mesurments![index].alt1!.isNotEmpty
                                                  ? AppColor.black
                                                  : Colors.grey[300],
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 4.5.w,
                                        ),
                                        Container(
                                          height: 42.h,
                                          width: 60.w,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(4.w),
                                            border: Border.all(
                                              color: Color.fromARGB(30, 0, 0, 0),
                                            ),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: item.mesurments![index].alt2 ?? 'alt2',
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w500,
                                              color: item.mesurments![index].alt2 != null &&
                                                      item.mesurments![index].alt2!.isNotEmpty
                                                  ? AppColor.black
                                                  : Colors.grey[300],
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              item.measurmentVoiceRecording != null && item.measurmentVoiceRecording!.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Measurement Voice Note",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ReusableAudioPlayer(
                          audioPaths: item.measurmentVoiceRecording!,
                          showDeleteButton: false,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              item.measurmentSizePreference != null && item.measurmentSizePreference!.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Readymade Size Preference",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ReusableText(
                          text: "Size : ${item.measurmentSizePreference}",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
            ],
          )
        ],
      ),
    );
  }
}
