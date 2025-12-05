import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_audio_player/reusable_audio_player.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

showMeasurementBottomSheet(
  BuildContext context, {
  required List<Mesurment> measurements,
  required List<String> voiceNote,
  required String readymadePref,
}) {
  String getMeasurment(Mesurment m) {
    if (m.size != null && m.size!.isNotEmpty) return ((m.size ?? '') + ' In');
    if (m.alt1 != null && m.alt1!.isNotEmpty) return ((m.alt1 ?? '') + ' In');
    if (m.alt2 != null && m.alt2!.isNotEmpty) return ((m.alt2 ?? '') + ' In');
    return '';
  }

  // Check what content is available
  bool hasCustomMeasurements = measurements.isNotEmpty;
  bool hasVoiceNote = voiceNote.isNotEmpty;
  bool hasReadymadeSize = readymadePref.isNotEmpty;

  // Create tabs list based on available content
  List<Tab> tabs = [];
  List<Widget> tabViews = [];

  if (hasCustomMeasurements) {
    tabs.add(Tab(text: "Custom"));
    tabViews.add(_buildCustomMeasurementsTab(measurements, getMeasurment));
  }

  if (hasVoiceNote) {
    tabs.add(Tab(text: "Voice"));
    tabViews.add(_buildVoiceNoteTab(voiceNote));
  }

  if (hasReadymadeSize) {
    tabs.add(Tab(text: "Readymade"));
    tabViews.add(_buildReadymadeSizeTab(readymadePref));
  }

  // If no content available, show empty state
  if (!hasCustomMeasurements && !hasVoiceNote && !hasReadymadeSize) {
    tabs.add(Tab(text: "Measurements"));
    tabViews.add(_buildEmptyState());
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => DefaultTabController(
      length: tabs.length,
      child: HookBuilder(builder: (context) {
        final tablet = useListenable(isTablet);
        return Container(
          height: MediaQuery.of(context).size.height * 0.65,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: EdgeInsets.only(top: 8.h),
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),

              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Measurements",
                      fontSize: tablet.value ? 22.sp : 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    ReusableCloseIcon(
                      iconColor: AppColor.pinkButton,
                      onTap: () {
                        context.pop();
                      },
                    )
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              // Tab Bar
              if (tabs.length > 1)
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: TabBar(
                    indicator: BoxDecoration(
                      color: AppColor.pinkButton,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey[600],
                    labelStyle: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    tabs: tabs,
                  ),
                ),

              SizedBox(height: tabs.length > 1 ? 20.h : 0),

              // Tab Content
              Expanded(
                child: tabs.length > 1 ? TabBarView(children: tabViews) : tabViews.first,
              ),
            ],
          ),
        );
      }),
    ),
  );
}

Widget _buildCustomMeasurementsTab(
  List<Mesurment> measurements,
  String Function(Mesurment) getMeasurment,
) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 24.w),
    child: SingleChildScrollView(
      physics: ClampingScrollPhysics(),
      child: HookBuilder(builder: (context) {
        final tablet = useListenable(isTablet);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              addAutomaticKeepAlives: true,
              addRepaintBoundaries: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: tablet.value ? 210.h : 170.h,
                mainAxisSpacing: 10.h,
                crossAxisSpacing: 15.w,
              ),
              itemCount: measurements.length,
              itemBuilder: (context, index) {
                Mesurment item = measurements[index];
                return SizedBox(
                  width: tablet.value ? 136.w : 126.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          displayLargeImage(
                            context,
                            path: item.mesurmentImage ?? item.customerOwnMeasurmentImage!,
                            imageType: ReusableImageType.Network,
                          );
                        },
                        child: Container(
                          width: 135.w,
                          height: 119.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r), border: Border.all(color: Color(0xff979797))),
                          child: Center(
                            child: ReusableImage(
                              imageUrl: item.mesurmentImage ?? item.customerOwnMeasurmentImage,
                              width: 135.w,
                              height: 119.h,
                              boxFit: BoxFit.fill,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 70.w,
                              child: ReusableText(
                                text: item.mesurmentName,
                                maxLines: 2,
                                fontFamily: AppFont.jost,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            SizedBox(
                              width: 40.w,
                              child: ReusableText(
                                text: getMeasurment(item),
                                maxLines: 2,
                                fontFamily: AppFont.jost,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColor.black.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 20.h),
          ],
        );
      }),
    ),
  );
}

Widget _buildVoiceNoteTab(List<String> voiceNote) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 24.w),
    child: SingleChildScrollView(
      physics: ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          ReusableText(
            text: "Measurement Voice Notes",
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 15.h),
          ReusableAudioPlayer(
            audioPaths: voiceNote,
            showDeleteButton: false,
          ),
          SizedBox(height: 20.h),
        ],
      ),
    ),
  );
}

Widget _buildReadymadeSizeTab(String readymadePref) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 24.w),
    child: SingleChildScrollView(
      physics: ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          ReusableText(
            text: "Readymade Size Preference",
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 15.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: ReusableText(
              text: "Size: ${readymadePref}",
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    ),
  );
}

Widget _buildEmptyState() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 24.w),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.straighten,
          size: 64.w,
          color: Colors.grey[400],
        ),
        SizedBox(height: 20.h),
        ReusableText(
          text: "No Measurements Available",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey[600],
        ),
        SizedBox(height: 10.h),
        ReusableText(
          text: "There are no measurements to display at this time.",
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: Colors.grey[500],
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
