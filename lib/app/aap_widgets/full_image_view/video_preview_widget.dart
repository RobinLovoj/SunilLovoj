// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

part of 'full_image_widget.dart';

class VideoPreviewWidget extends HookWidget {
  final String imagePath;
  const VideoPreviewWidget({
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    var _isVideoPlaying = useState<bool>(false);
    var _currentPostion = useState<Duration>(Duration());
    var _videoDuration = useState<Duration>(Duration());
    var _videoPlayerController =
        useMemoized<VideoPlayerController>(() => VideoPlayerController.networkUrl(Uri.parse(imagePath)));

    Future _initVideoPlayer() async {
      await _videoPlayerController.initialize();
      _videoDuration.value = _videoPlayerController.value.duration;
      Future.microtask(() {
        _videoPlayerController.addListener(() {
          if (_videoPlayerController.value.isPlaying) {
            _isVideoPlaying.value = true;
            _currentPostion.value = _videoPlayerController.value.position;
          } else {
            _isVideoPlaying.value = false;
            _currentPostion.value = _videoPlayerController.value.duration;
          }
        });
      });
    }

    useEffect(() {
      Future.microtask(() async {
        _initVideoPlayer();
      });
      return () {
        _videoPlayerController.dispose();
      };
    }, [imagePath]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 30.h,
        ),
        Expanded(
          flex: 6,
          child: Center(
            child: VideoPlayer(_videoPlayerController),
          ),
        ),
        Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            ShrinkButton(
              onPressed: () {
                if (_isVideoPlaying.value) {
                  _videoPlayerController.pause();
                } else {
                  _videoPlayerController.play();
                }
              },
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.white, width: 2.w),
                ),
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: _isVideoPlaying.value
                      ? Icon(
                          Feather.pause_circle,
                          key: Key('pause_icon_key'),
                          color: AppColor.pinkButton,
                          size: 24.sp,
                        )
                      : Icon(
                          Feather.play_circle,
                          key: Key('play_icon_key'),
                          color: AppColor.pinkButton,
                          size: 24.sp,
                        ),
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 25.w,
                right: 25.w,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "${DateFormat('mm:ss').format(DateTime(0).add(_currentPostion.value))}",
                    color: AppColor.pinkButton,
                    fontSize: 12.sp,
                  ),
                  ReusableText(
                    text: "${DateFormat('mm:ss').format(DateTime(0).add(_videoDuration.value))}",
                    color: AppColor.pinkButton,
                    fontSize: 12.sp,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Container(
              margin: EdgeInsets.only(left: 25.w, bottom: 44.h, right: 25.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(1.5.r),
                child: VideoProgressIndicator(
                  _videoPlayerController,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    playedColor: AppColor.pinkButton,
                    backgroundColor: AppColor.white,
                    bufferedColor: AppColor.greyText.withAlpha(58),
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
