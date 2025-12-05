import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

enum RecordingState { idle, recording, paused, completed }

class ModernAudioRecorder extends StatefulWidget {
  const ModernAudioRecorder({
    super.key,
    this.onStopRecord,
    this.onStart,
    this.isUploadPath = true,
    this.startOnTap = false,
    this.height,
    this.width,
    this.onTapStopRecord,
    this.showTimer = false,
    this.showPlaybackControls = false,
    this.size,
    this.primaryColor,
    this.backgroundColor,
  });

  final Function(String path)? onStopRecord;
  final Function(String path, String time)? onTapStopRecord;
  final VoidCallback? onStart;
  final bool isUploadPath;
  final double? height;
  final double? width;
  final bool startOnTap;
  final bool showTimer;
  final bool showPlaybackControls;
  final double? size;
  final Color? primaryColor;
  final Color? backgroundColor;

  @override
  State<ModernAudioRecorder> createState() => _ModernAudioRecorderState();
}

class _ModernAudioRecorderState extends State<ModernAudioRecorder> with TickerProviderStateMixin {
  // Core components
  final AudioRecorder _audioRecorder = AudioRecorder();
  late final AudioPlayer _audioPlayer;

  // Animation controllers
  late AnimationController _pulseController;
  late AnimationController _scaleController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;

  // State management
  RecordingState _recordingState = RecordingState.idle;
  bool _isPlaying = false;
  String _recordingPath = '';
  Duration _recordingDuration = Duration.zero;
  Duration _playbackPosition = Duration.zero;

  // Timer
  Timer? _recordingTimer;

  // Colors
  Color get _primaryColor => widget.primaryColor ?? AppColor.pinkButton;
  Color get _backgroundColor => widget.backgroundColor ?? Colors.grey.shade100;

  @override
  void initState() {
    super.initState();
    _initializeComponents();
  }

  void _initializeComponents() {
    _audioPlayer = AudioPlayer();
    _setupAnimations();
    _requestMicrophonePermission();
    _setupAudioPlayerListeners();
  }

  void _setupAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));
  }

  void _setupAudioPlayerListeners() {
    _audioPlayer.positionStream.listen((position) {
      if (mounted) {
        setState(() {
          _playbackPosition = position;
        });
      }
    });

    _audioPlayer.playerStateStream.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state.playing;
        });

        if (state.processingState == ProcessingState.completed) {
          setState(() {
            _isPlaying = false;
            _playbackPosition = Duration.zero;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _scaleController.dispose();
    _recordingTimer?.cancel();
    _audioPlayer.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<bool> _requestMicrophonePermission() async {
    final status = await Permission.microphone.status;

    if (status.isGranted) return true;

    if (status.isDenied) {
      final result = await Permission.microphone.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      _showPermissionDialog();
      return false;
    }

    return false;
  }

  void _showPermissionDialog() {
    showCupertinoDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Microphone Permission Required'),
        content: const Text('Please allow microphone access to record audio.'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: const Text('Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _startRecording() async {
    if (!await _requestMicrophonePermission()) return;

    try {
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      _recordingPath = '${tempDir.path}/recording_$timestamp.m4a';

      await _audioRecorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: _recordingPath,
      );

      setState(() {
        _recordingState = RecordingState.recording;
        _recordingDuration = Duration.zero;
      });

      _pulseController.repeat(reverse: true);
      _startRecordingTimer();

      widget.onStart?.call();
    } catch (e) {
      debugPrint('Error starting recording: $e');
    }
  }

  void _startRecordingTimer() {
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && _recordingState == RecordingState.recording) {
        setState(() {
          _recordingDuration = Duration(seconds: timer.tick);
        });
      }
    });
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      _recordingTimer?.cancel();
      _pulseController.stop();
      _pulseController.reset();

      setState(() {
        if (widget.showPlaybackControls) {
          _recordingState = RecordingState.completed;
          _recordingPath = path ?? _recordingPath;
        } else {
          // Reset to idle state when playback controls are not shown
          _recordingState = RecordingState.idle;
          _recordingPath = '';
          _recordingDuration = Duration.zero;
          _playbackPosition = Duration.zero;
          _isPlaying = false;
        }
      });

      final timeString = _formatDuration(_recordingDuration);
      widget.onStopRecord?.call(path ?? _recordingPath);
      widget.onTapStopRecord?.call(path ?? _recordingPath, timeString);
    } catch (e) {
      debugPrint('Error stopping recording: $e');
    }
  }

  Future<void> _togglePlayback() async {
    if (_recordingPath.isEmpty) return;

    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        if (_playbackPosition == Duration.zero) {
          await _audioPlayer.setFilePath(_recordingPath);
        }
        await _audioPlayer.play();
      }
    } catch (e) {
      debugPrint('Error toggling playback: $e');
    }
  }

  void _deleteRecording() {
    setState(() {
      _recordingState = RecordingState.idle;
      _recordingPath = '';
      _recordingDuration = Duration.zero;
      _playbackPosition = Duration.zero;
      _isPlaying = false;
    });
    _audioPlayer.stop();
  }

  void _handleTap() {
    _scaleController.forward().then((_) => _scaleController.reverse());

    if (widget.startOnTap) {
      switch (_recordingState) {
        case RecordingState.idle:
          _startRecording();
          break;
        case RecordingState.recording:
          _stopRecording();
          break;
        case RecordingState.completed:
          if (widget.showPlaybackControls) {
            _togglePlayback();
          } else {
            // Reset to idle if playback controls are not shown
            _deleteRecording();
          }
          break;
        case RecordingState.paused:
          break;
      }
    }
  }

  void _handleLongPress() {
    if (!widget.startOnTap) {
      _startRecording();
    }
  }

  void _handleLongPressEnd() {
    if (!widget.startOnTap && _recordingState == RecordingState.recording) {
      _stopRecording();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Widget _buildTimerDisplay() {
    if (!widget.showTimer || _recordingState == RecordingState.idle) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: _primaryColor.withValues(alpha: 0.2)),
      ),
      child: ReusableText(
        text: _formatDuration(_recordingDuration),
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        fontFamily: AppFont.poppins,
        color: _primaryColor,
      ),
    );
  }

  Widget _buildMainButton() {
    final size = widget.size ?? 56.sp;

    return AnimatedBuilder(
      animation: Listenable.merge([_pulseAnimation, _scaleAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getButtonColor(),
              border: Border.all(
                color: _getBorderColor(),
                width: 2.w,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_recordingState == RecordingState.recording)
                  Transform.scale(
                    scale: _pulseAnimation.value,
                    child: Container(
                      width: size * 0.7,
                      height: size * 0.7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _primaryColor.withValues(alpha: 0.3),
                      ),
                    ),
                  ),
                _buildButtonIcon(),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getButtonColor() {
    switch (_recordingState) {
      case RecordingState.idle:
        return Colors.white;
      case RecordingState.recording:
        return _primaryColor;
      case RecordingState.completed:
        return Colors.white;
      case RecordingState.paused:
        return Colors.white;
    }
  }

  Color _getBorderColor() {
    switch (_recordingState) {
      case RecordingState.idle:
        return _primaryColor;
      case RecordingState.recording:
        return _primaryColor;
      case RecordingState.completed:
        return _primaryColor;
      case RecordingState.paused:
        return _primaryColor;
    }
  }

  Widget _buildButtonIcon() {
    final iconSize = (widget.size ?? 56.sp) * 0.4;
    final iconColor = _recordingState == RecordingState.recording ? Colors.white : _primaryColor;

    switch (_recordingState) {
      case RecordingState.idle:
        return widget.startOnTap
            ? Icon(Feather.mic, size: iconSize, color: iconColor)
            : SvgPicture.asset(
                SvgImages.micPinkIcon,
                width: iconSize,
                height: iconSize,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              );
      case RecordingState.recording:
        return widget.startOnTap
            ? Icon(Icons.stop_rounded, size: iconSize, color: iconColor)
            : Container(
                width: iconSize * 0.6,
                height: iconSize * 0.6,
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              );
      case RecordingState.completed:
        if (widget.showPlaybackControls) {
          return Icon(
            _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
            size: iconSize,
            color: iconColor,
          );
        } else {
          // Show mic icon when playback controls are disabled
          return widget.startOnTap
              ? Icon(Feather.mic, size: iconSize, color: iconColor)
              : SvgPicture.asset(
                  SvgImages.micPinkIcon,
                  width: iconSize,
                  height: iconSize,
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                );
        }
      case RecordingState.paused:
        return Icon(Icons.play_arrow_rounded, size: iconSize, color: iconColor);
    }
  }

  Widget _buildActionButtons() {
    if (_recordingState != RecordingState.completed || !widget.showPlaybackControls) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildActionButton(
            icon: Icons.delete_outline_rounded,
            onTap: _deleteRecording,
            color: Colors.red.shade400,
          ),
          SizedBox(width: 24.w),
          _buildActionButton(
            icon: _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
            onTap: _togglePlayback,
            color: _primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44.w,
        height: 44.h,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Icon(
          icon,
          color: color,
          size: 20.sp,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTimerDisplay(),
        GestureDetector(
          onTap: _handleTap,
          onLongPress: _handleLongPress,
          onLongPressEnd: (_) => _handleLongPressEnd(),
          child: _buildMainButton(),
        ),
        _buildActionButtons(),
      ],
    );
  }
}
