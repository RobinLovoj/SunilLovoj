import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class DrawingPoint {
  int id;
  List<Offset> offsets;
  Color color;
  double width;
  ui.Image? image;

  DrawingPoint({
    this.id = -1,
    this.offsets = const [],
    this.color = Colors.black,
    this.width = 2,
    this.image,
  });

  DrawingPoint copyWith({List<Offset>? offsets, ui.Image? image}) {
    return DrawingPoint(
      id: id,
      color: color,
      width: width,
      offsets: offsets ?? this.offsets,
      image: image ?? this.image,
    );
  }
}
