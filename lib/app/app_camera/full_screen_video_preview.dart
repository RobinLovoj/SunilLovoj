// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideoPreview extends HookWidget {
  const FullScreenVideoPreview({
    super.key,
    required this.path,
    this.isNetwork = false,
  });
  final String path;
  final bool isNetwork;

  @override
  Widget build(BuildContext context) {
    var _isPlaying = useState<bool>(false);
    var _currentPostion = useState<Duration>(Duration());
    var _videoPlayerController = useMemoized(
        () => isNetwork ? VideoPlayerController.networkUrl(Uri.parse(path)) : VideoPlayerController.file(File(path)));
    Future _initVideoPlayer() async {
      await _videoPlayerController.initialize();
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        _videoPlayerController.addListener(() {
          if (_videoPlayerController.value.isPlaying) {
            _isPlaying.value = true;
            _currentPostion.value = _videoPlayerController.value.position;
          } else {
            _isPlaying.value = false;
            _currentPostion.value = _videoPlayerController.value.duration;
          }
        });
      });
    }

    useEffect(() {
      _initVideoPlayer();
      return () => _videoPlayerController.dispose();
    }, const []);
    return Scaffold(
      backgroundColor: Colors.black26,
      appBar: AppBar(
        leading: InkWell(
          child: Padding(
            padding: EdgeInsets.only(left: 12.w),
            child: Icon(
              AntDesign.leftcircle,
              color: AppColor.pinkButton,
              size: 32.sp,
            ),
          ),
          onTap: () {
            _videoPlayerController.dispose();
            Navigator.pop(context);
          },
        ),
        elevation: 0,
        actions: [],
        backgroundColor: Colors.black26,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height,
            alignment: Alignment.center,
            child: AspectRatio(
              aspectRatio: _videoPlayerController.value.aspectRatio,
              child: VideoPlayer(_videoPlayerController),
            ),
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                width: double.maxFinite,
                color: Colors.white,
                padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 10.h, top: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (_isPlaying.value) {
                          _videoPlayerController.pause();
                        } else {
                          _videoPlayerController.play();
                        }
                      },
                      child: AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: Container(
                          width: 40.w,
                          height: 40.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, border: Border.all(width: 2.w, color: AppColor.pinkButton)),
                          child: Icon(
                            _isPlaying.value ? Feather.pause : Feather.play,
                            color: AppColor.white,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: "${DateFormat('mm:ss').format(DateTime(0).add(_currentPostion.value))}",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColor.white,
                          ),
                          ReusableText(
                            text:
                                "${DateFormat('mm:ss').format(DateTime(0).add(_videoPlayerController.value.duration))}",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColor.white,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    VideoProgressIndicator(
                      _videoPlayerController,
                      allowScrubbing: true,
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      colors: VideoProgressColors(
                        playedColor: AppColor.pinkButton,
                        backgroundColor: AppColor.white,
                        bufferedColor: AppColor.greyText.withAlpha(58),
                      ),
                    ),
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
