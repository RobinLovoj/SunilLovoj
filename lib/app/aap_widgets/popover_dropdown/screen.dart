import 'dart:ui';

import 'package:flutter/material.dart';

abstract class Screen {
  static MediaQueryData get mediaQuery => MediaQueryData.fromView(
        PlatformDispatcher.instance.views.first,
      );

  static double get width => mediaQuery.size.width;

  static double get height => mediaQuery.size.height;

  static double get scale => mediaQuery.devicePixelRatio;

  static double get statusBar => mediaQuery.padding.top;

  static double get bottomBar => mediaQuery.padding.bottom;
}
