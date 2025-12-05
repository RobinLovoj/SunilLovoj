import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableAudioPlayer extends HookWidget {
  final List<String> audioPaths;
  final Function(int)? onDelete;
  final bool showDeleteButton;

  const ReusableAudioPlayer({
    Key? key,
    required this.audioPaths,
    this.onDelete,
    this.showDeleteButton = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final audioPlayer = useAudio();
    final currentlyPlayingIndex = useState<int?>(null);
    final isPlaying = useState<bool>(false);
    final durations = useState<Map<int, Duration>>({});
    final positions = useState<Map<int, Duration>>({});
    final subscriptions = useRef<List<StreamSubscription>>([]);

    useEffect(() {
      final initialPositions = <int, Duration>{};
      for (int i = 0; i < audioPaths.length; i++) {
        initialPositions[i] = Duration.zero;
      }
      positions.value = initialPositions;

      Future<void> loadDurations() async {
        final newDurations = <int, Duration>{};

        for (int i = 0; i < audioPaths.length; i++) {
          try {
            final tempPlayer = AudioPlayer();

            if (audioPaths[i].startsWith('http') || audioPaths[i].startsWith('https')) {
              await tempPlayer.setUrl(audioPaths[i]);
            } else {
              await tempPlayer.setFilePath(audioPaths[i]);
            }

            Duration? duration = tempPlayer.duration;
            if (duration == null) {
              await Future.delayed(Duration(milliseconds: 100));
              duration = tempPlayer.duration;
            }

            newDurations[i] = duration ?? Duration.zero;
            debugPrint("Audio $i duration: ${duration ?? Duration.zero}");

            await tempPlayer.dispose();
          } catch (e) {
            debugPrint("Error loading duration for audio $i: $e");
            newDurations[i] = Duration.zero;
          }
        }

        try {
          durations.value = newDurations;
        } catch (e) {
          debugPrint("Error Updating Duration $e");
        }
        debugPrint("All durations loaded: $newDurations");
      }

      loadDurations();

      return null;
    }, [audioPaths]);

    useEffect(() {
      for (var sub in subscriptions.value) {
        sub.cancel();
      }
      subscriptions.value.clear();

      final playerStateSubscription = audioPlayer.playerStateStream.listen((state) {
        final nowPlaying = state.playing;

        isPlaying.value = nowPlaying;

        if (state.processingState == ProcessingState.completed) {
          currentlyPlayingIndex.value = null;
          isPlaying.value = false;

          final currentIndex = currentlyPlayingIndex.value;
          if (currentIndex != null) {
            positions.value = {
              ...positions.value,
              currentIndex: Duration.zero,
            };
          }
        }
      });

      final positionSubscription = audioPlayer.positionStream.listen((position) {
        final currentIndex = currentlyPlayingIndex.value;
        if (currentIndex != null) {
          positions.value = {
            ...positions.value,
            currentIndex: position,
          };
        }
      });

      final durationSubscription = audioPlayer.durationStream.listen((duration) {
        final currentIndex = currentlyPlayingIndex.value;
        if (currentIndex != null && duration != null) {
          durations.value = {
            ...durations.value,
            currentIndex: duration,
          };
        }
      });

      subscriptions.value = [
        playerStateSubscription,
        positionSubscription,
        durationSubscription,
      ];

      return () {
        for (var sub in subscriptions.value) {
          sub.cancel();
        }
        subscriptions.value.clear();
      };
    }, [audioPlayer]);

    useEffect(() {
      return () {
        for (var sub in subscriptions.value) {
          sub.cancel();
        }
        subscriptions.value.clear();

        audioPlayer.stop();
      };
    }, []);

    Future<void> togglePlayPause(int index) async {
      try {
        final currentIndex = currentlyPlayingIndex.value;
        final playerIsPlaying = isPlaying.value;

        if (currentIndex == index && playerIsPlaying) {
          await audioPlayer.pause();
          isPlaying.value = false;
        } else {
          if (currentIndex != null && currentIndex != index) {
            await audioPlayer.stop();
            positions.value = {
              ...positions.value,
              currentIndex: Duration.zero,
            };
          }

          if (audioPaths[index].startsWith('http') || audioPaths[index].startsWith('https')) {
            debugPrint("Playing the URL --> ${audioPaths[index]}");
            await audioPlayer.setUrl(audioPaths[index]);
          } else {
            await audioPlayer.setFilePath(audioPaths[index]);
          }

          currentlyPlayingIndex.value = index;

          await audioPlayer.play();
          isPlaying.value = true;
        }
      } catch (e, stackTrace) {
        debugPrint("Error toggling play/pause: $e $stackTrace");
        isPlaying.value = false;
        currentlyPlayingIndex.value = null;

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not play audio: ${e.toString()}')),
          );
        }
      }
    }

    Future<void> seekAudio(int index, Duration position) async {
      try {
        if (currentlyPlayingIndex.value == index) {
          await audioPlayer.seek(position);
          positions.value = {
            ...positions.value,
            index: position,
          };
        }
      } catch (e) {
        debugPrint("Error seeking audio: $e");
      }
    }

    return Column(
      children: [
        for (int i = 0; i < audioPaths.length; i++)
          _AudioItem(
            index: i,
            path: audioPaths[i],
            isPlaying: currentlyPlayingIndex.value == i && isPlaying.value,
            duration: durations.value[i] ?? Duration.zero,
            position: positions.value[i] ?? Duration.zero,
            onPlayPause: togglePlayPause,
            onSeek: seekAudio,
            onDelete: onDelete != null ? () => onDelete!(i) : null,
            showDeleteButton: showDeleteButton,
          ),
      ],
    );
  }
}

class _AudioItem extends HookWidget {
  final int index;
  final String path;
  final bool isPlaying;
  final Duration duration;
  final Duration position;
  final Function(int) onPlayPause;
  final Function(int, Duration) onSeek;
  final VoidCallback? onDelete;
  final bool showDeleteButton;

  const _AudioItem({
    required this.index,
    required this.path,
    required this.isPlaying,
    required this.duration,
    required this.position,
    required this.onPlayPause,
    required this.onSeek,
    this.onDelete,
    this.showDeleteButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Voice ${index + 1}",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    fontSize: tablet.value ? 16.sp : 14.sp,
                    color: Colors.black,
                  ),
                ),
              ),
              if (showDeleteButton && onDelete != null)
                GestureDetector(
                  onTap: onDelete,
                  child: Icon(
                    Feather.trash,
                    size: tablet.value ? 24.sp : 18.sp,
                    color: Colors.grey,
                  ),
                ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => onPlayPause(index),
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.black, width: 2.w),
                  ),
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 300),
                    child: Icon(
                      isPlaying ? Feather.pause_circle : Feather.play_circle,
                      key: ValueKey(isPlaying ? 'pause_$index' : 'play_$index'),
                      color: AppColor.pinkButton,
                      size: 24.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15.w),
              Expanded(
                flex: 8,
                child: ProgressBar(
                  baseBarColor: Colors.grey.withValues(alpha: 0.5),
                  progressBarColor: AppColor.pinkButton,
                  thumbColor: Colors.transparent,
                  thumbGlowColor: Colors.transparent,
                  timeLabelLocation: TimeLabelLocation.above,
                  timeLabelTextStyle: TextStyle(
                    fontSize: 10.sp,
                    color: AppColor.pinkButton,
                    fontFamily: AppFont.poppins,
                  ),
                  barHeight: 6.w,
                  progress: position,
                  total: duration,
                  onSeek: (newPosition) => onSeek(index, newPosition),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
