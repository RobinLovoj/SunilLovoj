import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_audio_player/reusable_audio_player.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/data_constant/video_thumb_generator.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

// instruction_types.dart
enum InstructionType {
  photo,
  video,
  voice,
  handNotes,
}

class InstructionTypeConfig {
  final String title;
  final String emptyMessage;
  final IconData icon;

  const InstructionTypeConfig({
    required this.title,
    required this.emptyMessage,
    required this.icon,
  });
}

class InstructionTypeHelper {
  static const Map<InstructionType, InstructionTypeConfig> _configs = {
    InstructionType.photo: InstructionTypeConfig(
      title: 'Sketch Camera',
      emptyMessage: 'No photos available',
      icon: Feather.camera,
    ),
    InstructionType.video: InstructionTypeConfig(
      title: 'Video Notes',
      emptyMessage: 'No videos available',
      icon: Feather.video,
    ),
    InstructionType.voice: InstructionTypeConfig(
      title: 'Voice Notes',
      emptyMessage: 'No voice notes available',
      icon: Feather.mic,
    ),
    InstructionType.handNotes: InstructionTypeConfig(
      title: 'Hand Notes',
      emptyMessage: 'No hand notes available',
      icon: Feather.edit_3,
    ),
  };

  static InstructionTypeConfig getConfig(InstructionType type) {
    return _configs[type]!;
  }
}

class SpecialInstructionsBottomSheet extends HookWidget {
  final List<SpecialInstruction> specialInstructions;

  const SpecialInstructionsBottomSheet({
    Key? key,
    required this.specialInstructions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: "Special Instructions",
                  fontSize: 20.sp,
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
          Divider(height: 1.h),
          // Content
          Expanded(
            child: specialInstructions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Feather.file_text,
                          size: 48.sp,
                          color: Colors.grey[400],
                        ),
                        SizedBox(height: 16.h),
                        ReusableText(
                          text: "No Special Instructions Available",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.all(24.w),
                    itemCount: specialInstructions.length,
                    separatorBuilder: (context, index) => SizedBox(height: 16.h),
                    itemBuilder: (context, index) {
                      return InstructionItemWidget(
                        instruction: specialInstructions[index],
                        index: index,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class InstructionItemWidget extends HookWidget {
  final SpecialInstruction instruction;
  final int index;

  const InstructionItemWidget({
    Key? key,
    required this.instruction,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReusableText(
            text: "Instruction ${index + 1}",
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.pinkButton,
          ),
          SizedBox(height: 16.h),
          // Photos section
          if (_hasPhotos) ...[
            _buildInstructionSection(
              type: InstructionType.photo,
              child: PhotoGridWidget(photos: instruction.instructionPhoto!),
            ),
            _buildDivider(),
          ],
          // Videos section
          if (_hasVideos) ...[
            _buildInstructionSection(
              type: InstructionType.video,
              child: VideoGridWidget(videos: instruction.instructionNotes!),
            ),
            _buildDivider(),
          ],
          // Voice notes section
          if (_hasVoiceNotes) ...[
            _buildInstructionSection(
              type: InstructionType.voice,
              child: VoiceNotesWidget(voiceNotes: instruction.instructionVoice!),
            ),
            _buildDivider(),
          ],
          // Hand notes section
          if (_hasHandNotes) ...[
            _buildInstructionSection(
              type: InstructionType.handNotes,
              child: HandNotesWidget(handNotes: instruction.instructionHandNotes!),
            ),
          ],
        ],
      ),
    );
  }

  bool get _hasPhotos => instruction.instructionPhoto?.isNotEmpty == true;
  bool get _hasVideos => instruction.instructionNotes?.isNotEmpty == true;
  bool get _hasVoiceNotes => instruction.instructionVoice?.isNotEmpty == true;
  bool get _hasHandNotes => instruction.instructionHandNotes?.isNotEmpty == true;

  Widget _buildInstructionSection({
    required InstructionType type,
    required Widget child,
  }) {
    final config = InstructionTypeHelper.getConfig(type);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              config.icon,
              size: 20.sp,
              color: AppColor.pinkButton,
            ),
            SizedBox(width: 8.w),
            ReusableText(
              text: config.title,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(height: 12.h),
        child,
      ],
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Divider(color: Colors.grey[300]),
    );
  }
}

class PhotoGridWidget extends StatelessWidget {
  final List<String> photos;

  const PhotoGridWidget({Key? key, required this.photos}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: photos.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              displayLargeImage(
                context,
                path: photos[index],
                type: FullScreenType.IMAGE,
              );
            },
            child: Stack(
              children: [
                Container(
                  width: 80.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: ReusableImage(
                      imageUrl: photos[index],
                      reusableImageType: ReusableImageType.Network,
                      width: 80.w,
                      height: 80.h,
                      boxFit: BoxFit.cover,
                      fullScreen: true,
                    ),
                  ),
                ),
                Positioned(
                    bottom: 0,
                    left: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.white,
                      ),
                      padding: EdgeInsets.all(6.w),
                      child: Center(
                        child: ReusableText(
                          text: "${index + 1}",
                          fontSize: 10.sp,
                          color: AppColor.pinkButton,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ))
              ],
            ),
          );
        },
      ),
    );
  }
}

class VideoGridWidget extends StatelessWidget {
  final List<String> videos;

  const VideoGridWidget({Key? key, required this.videos}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: videos.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          return Stack(
            children: [
              VideoThumbnailWidget(
                videoUrl: videos[index],
                onTap: () {
                  displayLargeImage(
                    context,
                    path: videos[index],
                    type: FullScreenType.VIDEO,
                  );
                },
              ),
              Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.white,
                    ),
                    padding: EdgeInsets.all(6.w),
                    child: Center(
                      child: ReusableText(
                        text: "${index + 1}",
                        fontSize: 10.sp,
                        color: AppColor.pinkButton,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ))
            ],
          );
        },
      ),
    );
  }
}

class VideoThumbnailWidget extends HookWidget {
  final String videoUrl;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final bool showBorder;
  final double? radius;

  const VideoThumbnailWidget({
    Key? key,
    required this.videoUrl,
    required this.onTap,
    this.width,
    this.height,
    this.showBorder = true,
    this.radius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final thumbnail = useState<String>('');
    final isDisposed = useRef(false);

    useEffect(() {
      Future<void> generateThumbnail() async {
        try {
          final thumbnailFile = await AppThumbnailGenerator().generate(
            videoUrl,
            quality: 80,
            position: 1,
          );
          if (!isDisposed.value && thumbnailFile != null) {
            thumbnail.value = thumbnailFile;
          }
        } catch (e) {
          debugPrint('Error generating thumbnail: $e');
        }
      }

      generateThumbnail();

      return () {
        isDisposed.value = true;
      };
    }, [videoUrl]);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 80.w,
        height: height ?? 80.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius ?? 12.r),
          border: showBorder ? Border.all(color: Colors.grey[400]!) : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius ?? 12.r),
          child: Stack(
            children: [
              if (thumbnail.value.isNotEmpty)
                ReusableImage(
                  imagePath: thumbnail.value,
                  reusableImageType: ReusableImageType.File,
                  width: width ?? 80.w,
                  height: height ?? 80.h,
                  boxFit: BoxFit.cover,
                  fullScreen: true,
                )
              else
                Container(
                  width: width ?? 80.w,
                  height: height ?? 80.h,
                  color: Colors.grey[200],
                ),
              Center(
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Feather.play,
                    size: 20.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VoiceNotesWidget extends StatelessWidget {
  final List<String> voiceNotes;

  const VoiceNotesWidget({Key? key, required this.voiceNotes}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ReusableAudioPlayer(
      audioPaths: voiceNotes,
      showDeleteButton: false,
    );
    // ListView.separated(
    //   shrinkWrap: true,
    //   physics: NeverScrollableScrollPhysics(),
    //   itemCount: voiceNotes.length,
    //   separatorBuilder: (context, index) => SizedBox(height: 12.h),
    //   itemBuilder: (context, index) {
    //     return (
    //       audioUrl: voiceNotes[index],
    //       index: index,
    //     );
    //   },
    // );
  }
}

class HandNotesWidget extends StatelessWidget {
  final List<String> handNotes;

  const HandNotesWidget({Key? key, required this.handNotes}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: handNotes.length,
      separatorBuilder: (context, index) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.pinkButton.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: ReusableText(
                  text: "${index + 1}",
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColor.pinkButton,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ReusableText(
                  text: handNotes[index],
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey[700],
                  maxLines: null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

void showSpecialInstructionsBottomSheet(
  BuildContext context, {
  required List<SpecialInstruction> specialInstructions,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    enableDrag: true,
    builder: (BuildContext context) {
      return SpecialInstructionsBottomSheet(
        specialInstructions: specialInstructions,
      );
    },
  );
}
