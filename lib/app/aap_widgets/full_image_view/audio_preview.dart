// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

part of 'full_image_widget.dart';

class AudioPreviewWidget extends HookWidget {
  final String imagePath;
  const AudioPreviewWidget({
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(duration: Duration(milliseconds: 600));
    var _audioPlayer = useAudio();
    var isPlaying = useState<bool>(false);
    var _duration = useState<Duration>(Duration.zero);
    var _current = useState<Duration>(Duration.zero);

    useEffect(() {
      Future.microtask(() async {
        await _audioPlayer.setUrl(imagePath);
        _duration.value = await _audioPlayer.duration ?? Duration.zero;
        _duration.notifyListeners();
      });
      return () {
        _audioPlayer.dispose();
      };
    }, [imagePath]);

    Future<void> playRecord() async {
      try {
        if (!isPlaying.value) {
          _audioPlayer.play();
          isPlaying.value = true;
          isPlaying.notifyListeners();
          try {
            await _audioPlayer.positionStream.listen((event) {
              try {
                _current.value = event;
                _current.notifyListeners();
                if (_duration.value != Duration.zero) {
                  animationController.value = _current.value.inMilliseconds / _duration.value.inMilliseconds;
                }
              } catch (e) {
                debugPrint("Error in changing State $e");
              }
            });
          } catch (e) {
            debugPrint("Error in Postion Stream $e");
          }
          try {
            await _audioPlayer.playerStateStream.listen((event) {
              debugPrint("Event ${event}");
              if (event.processingState == ProcessingState.completed) {
                try {
                  _audioPlayer.seek(Duration.zero);
                  _audioPlayer.pause();
                } catch (e) {
                  debugPrint("Error in Stopping State $e");
                }

                try {
                  animationController.value = 0.0;
                  isPlaying.value = false;
                  _current.value = Duration.zero;
                  _current.notifyListeners();
                  isPlaying.notifyListeners();
                } catch (e) {
                  debugPrint("Error in changing State $e");
                }
              }
            });
          } catch (e) {
            debugPrint("Error in Player State Stream $e");
          }
        } else {
          animationController.value = 0.0;
          _audioPlayer.pause();
          isPlaying.value = false;
          isPlaying.notifyListeners();
        }
      } catch (e) {
        debugPrint("Audio Play Error ${e}");
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(height: 30.h),
        Lottie.asset(
          'assets/animated_icons/wave_audio.json',
          controller: animationController,
          repeat: false,
          reverse: true,
        ),
        Column(
          children: [
            ShrinkButton(
              onPressed: () {
                playRecord();
              },
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.white, width: 2.w),
                ),
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: isPlaying.value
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
            Container(
              margin: EdgeInsets.only(left: 25.w, bottom: 44.h, right: 25.w),
              child: ProgressBar(
                baseBarColor: Colors.grey.withValues(alpha: 0.5),
                progressBarColor: AppColor.pinkButton,
                thumbColor: Colors.transparent,
                thumbGlowColor: Colors.transparent,
                timeLabelTextStyle: TextStyle(
                  color: AppColor.white,
                  fontSize: 16.sp,
                ),
                timeLabelLocation: TimeLabelLocation.above,
                barHeight: 6.w,
                progress: _current.value,
                total: _duration.value,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
