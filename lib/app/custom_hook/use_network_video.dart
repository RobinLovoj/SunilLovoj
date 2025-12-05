import 'dart:io';

import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

VideoPlayerController useNetworkVideo({
  required String url,
  bool autoPlay = false,
  bool looping = false,
  Future<ClosedCaptionFile>? closedCaptionFile,
  VideoPlayerOptions? videoPlayerOptions,
  Map<String, String> httpHeaders = const {},
}) {
  final controller = useMemoized(
    () => VideoPlayerController.networkUrl(
      Uri.parse(url),
      closedCaptionFile: closedCaptionFile,
      videoPlayerOptions: videoPlayerOptions,
      httpHeaders: httpHeaders,
    ),
    [url, closedCaptionFile, videoPlayerOptions, httpHeaders],
  );

  useEffect(() {
    try {
      controller
        ..initialize()
        ..setLooping(looping);
    } catch (e) {
      debugPrint("Error initializing Video Controller on Network");
    }

    if (autoPlay) {
      controller.play();
    }

    return controller.dispose;
  }, [url, closedCaptionFile, videoPlayerOptions, httpHeaders]);

  return controller;
}

VideoPlayerController useFilVideo({
  required String path,
  bool autoPlay = false,
  bool looping = false,
  Future<ClosedCaptionFile>? closedCaptionFile,
  VideoPlayerOptions? videoPlayerOptions,
  Map<String, String> httpHeaders = const {},
}) {
  final controller = useMemoized(
    () => VideoPlayerController.file(
      File(path),
      closedCaptionFile: closedCaptionFile,
      videoPlayerOptions: videoPlayerOptions,
      httpHeaders: httpHeaders,
    ),
    [path, closedCaptionFile, videoPlayerOptions, httpHeaders],
  );

  useEffect(() {
    try {
      controller
        ..initialize()
        ..setLooping(looping);
    } catch (e) {
      debugPrint("Error initializing Video Controller on Network");
    }

    if (autoPlay) {
      controller.play();
    }

    return controller.dispose;
  }, [path, closedCaptionFile, videoPlayerOptions, httpHeaders]);

  return controller;
}
