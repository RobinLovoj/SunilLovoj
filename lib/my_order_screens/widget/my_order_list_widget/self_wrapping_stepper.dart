import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class StepData {
  StepData(
    this.label, {
    this.done = false,
    String? topLabel,
    this.isOverdue = false,
    this.elapsedTimeText,
    this.isDisabled = false,
  }) : topLabel = topLabel ?? '';

  final String label;
  final String topLabel;
  final bool done;
  final bool isOverdue;
  final String? elapsedTimeText;
  final bool isDisabled;
  late Offset pos;
}

class SnakePainter extends CustomPainter {
  SnakePainter({
    required this.maxWidth,
    required this.steps,
    required this.animationValue,
    this.perRowOverride,
    this.blinkIndexOverride,
  });

  final double maxWidth;
  final List<StepData> steps;
  final double animationValue;
  final int? perRowOverride;
  final int? blinkIndexOverride;

  static double radius = 12.r;
  static double marginH = 12.w;
  static double circleMarginH = 36.w;
  static double injRowGap = 50.0 * 1.4;
  static Color pink = AppColor.pinkButton;
  static Color blinkOrange = Colors.orange;
  static Color grey = Color(0xFFBBBBBB);
  static TextStyle labelStyle = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  static TextStyle topLabelStyle = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );


  
  @override
  void paint(Canvas canvas, Size size) {
    final int perRow = (perRowOverride ?? 3).clamp(2, 6);

    final List<Offset> pathPositions = <Offset>[];
    final List<Offset> circlePositions = <Offset>[];
    final List<int> stepToPathIndex = <int>[];

    double y = radius + 50.0;
    bool ltr = false;
    int idx = 0;

    // Shift left by increasing right margin
    final double leftMargin = marginH;
    final double rightMargin = marginH + 40.w; // Increased right margin to shift left
    final double leftCircleMargin = circleMarginH;
    final double rightCircleMargin = circleMarginH + 40.w; // Increased right margin to shift left
    
    final double pathStepPitch = (maxWidth - leftMargin - rightMargin) / (perRow - 1);
    final double circleAvailableWidth = maxWidth - leftCircleMargin - rightCircleMargin;
    final double circleStepPitch = circleAvailableWidth / (perRow - 1);
    
    // Store circleStepPitch for text width calculation
    final double stepSpacing = circleStepPitch;

    while (idx < steps.length) {
      final int count = math.min(perRow, steps.length - idx);
      for (int i = 0; i < count; i++) {
        final double pathX = ltr ? leftMargin + i * pathStepPitch : maxWidth - rightMargin - i * pathStepPitch;
        pathPositions.add(Offset(pathX, y));
        stepToPathIndex.add(pathPositions.length - 1);

        final double circleX =
        ltr ? leftCircleMargin + i * circleStepPitch : maxWidth - rightCircleMargin - i * circleStepPitch;
        circlePositions.add(Offset(circleX, y));

        steps[idx + i].pos = Offset(circleX, y);
      }
      idx += count;
      if (idx >= steps.length) break;

      y += injRowGap;
      final Offset circleAnchor = circlePositions[idx - 1];

      final bool nextRowLtr = !ltr;
      final double dropX = nextRowLtr ? leftMargin : maxWidth - rightMargin;
      pathPositions.add(Offset(dropX, y));
      circlePositions.add(Offset(circleAnchor.dx, y));
      if (idx >= steps.length) break;

      y += injRowGap;
      ltr = !ltr;
      final double lastX = pathPositions.isNotEmpty ? pathPositions.last.dx : dropX;
      pathPositions.add(Offset(lastX, y));
    }

    int lastCompletedIndex = -1;
    for (int i = 0; i < steps.length; i++) {
      if (steps[i].done) {
        lastCompletedIndex = i;
      }
    }

    // Blink only when explicitly requested (accept stage), otherwise no blink
    final int nextStepIndex = blinkIndexOverride ?? -1;
    final int lastCompletedPathIndex = lastCompletedIndex >= 0
        ? stepToPathIndex[lastCompletedIndex]
        : -1;

    // Use path positions directly without extension to avoid extra lines at start/end
    final List<Offset> extendedPathPoints = pathPositions;

    if (lastCompletedIndex >= 0) {
      final Path completedPath = Path();
      _drawPathSegment(
        completedPath,
        extendedPathPoints,
        0,
        math.min(lastCompletedPathIndex + 1, extendedPathPoints.length),
      );

      canvas.drawPath(
        completedPath,
        Paint()
          ..color = pink
          ..strokeWidth = 3.w
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );
    }

    if (lastCompletedIndex < steps.length - 1) {
      final Path remainingPath = Path();
      final int startIdx = math.max(0, lastCompletedPathIndex);
      _drawPathSegment(
        remainingPath,
        extendedPathPoints,
        startIdx,
        extendedPathPoints.length,
      );

      canvas.drawPath(
        remainingPath,
        Paint()
          ..color = grey
          ..strokeWidth = 2.w
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );
    }

    for (int stepIndex = 0; stepIndex < steps.length; stepIndex++) {
      final StepData s = steps[stepIndex];

      final bool showTopLabel =
          s.topLabel.isNotEmpty && (s.isDisabled || (s.topLabel != '...' && !s.isOverdue));
      if (showTopLabel) {
        // Very strict text width constraint - use 60% of step spacing
        final double maxTextWidth = (stepSpacing * 0.6).clamp(25.w, 70.w);
        // Truncate text if too long
        String displayText = s.topLabel;
        final TextPainter testTp = TextPainter(
          text: TextSpan(text: displayText, style: topLabelStyle.copyWith(fontSize: 11.sp)),
          textDirection: TextDirection.ltr,
        )..layout();
        if (testTp.width > maxTextWidth) {
          // Find the max length that fits
          while (displayText.length > 1) {
            final testText = displayText.substring(0, displayText.length - 1) + '...';
            final tp = TextPainter(
              text: TextSpan(text: testText, style: topLabelStyle.copyWith(fontSize: 11.sp)),
              textDirection: TextDirection.ltr,
            )..layout();
            if (tp.width <= maxTextWidth) {
              displayText = testText;
              break;
            }
            displayText = displayText.substring(0, displayText.length - 1);
          }
        }
        
        final TextPainter topTp = TextPainter(
          text: TextSpan(
            text: displayText,
            style: topLabelStyle.copyWith(
              fontSize: 11.sp, // Smaller to fit
              color: s.isDisabled ? const Color(0xffA0A0A0) : Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        )..layout();
        
        // Very strict bounds checking - ensure text stays centered and within step bounds
        final double halfWidth = topTp.width / 2;
        final double stepLeftBound = s.pos.dx - stepSpacing / 2 + 5.w; // Add small padding
        final double stepRightBound = s.pos.dx + stepSpacing / 2 - 5.w; // Add small padding
        final double textX = (s.pos.dx - halfWidth).clamp(stepLeftBound, stepRightBound - topTp.width);
        
        topTp.paint(
          canvas,
          Offset(
            textX,
            s.pos.dy - radius - 12 - topTp.height / 2,
          ),
        );
      }

      Color fillColor;
      Color strokeColor;

      // If step is disabled, keep it greyed out
      if (s.isDisabled) {
        fillColor = Colors.grey.shade300;
        strokeColor = Colors.grey.shade400;
      } else if (s.done) {
        fillColor = pink;
        strokeColor = pink;
      } else if (s.isOverdue) {
        // Show red if step is overdue (more than 2 hours)
        fillColor = Colors.red;
        strokeColor = Colors.red;
      } else if (stepIndex == nextStepIndex && nextStepIndex < steps.length) {
        // Only blink if step is NOT completed
        final double blinkValue = (math.sin(animationValue * math.pi * 2) + 1) / 2;
        fillColor = Color.lerp(Colors.white, blinkOrange, blinkValue)!;
        strokeColor = Color.lerp(grey, blinkOrange, blinkValue)!;
      } else {
        fillColor = Colors.white;
        strokeColor = grey;
      }

      canvas.drawCircle(
        s.pos,
        radius,
        Paint()
          ..color = fillColor
          ..style = PaintingStyle.fill,
      );
      canvas.drawCircle(
        s.pos,
        radius,
        Paint()
          ..color = strokeColor
          ..strokeWidth = 1.w
          ..style = PaintingStyle.stroke,
      );

      // Add a pulsing outer glow when this step is blinking (accept/in-progress)
      if (stepIndex == nextStepIndex && nextStepIndex < steps.length) {
        final double blinkValue = (math.sin(animationValue * math.pi * 2) + 1) / 2; // 0..1
        final double outerRadius = radius * (1.15 + 0.45 * blinkValue); // subtle scale 1.15 -> 1.6
        canvas.drawCircle(
          s.pos,
          outerRadius,
          Paint()
            ..color = blinkOrange.withOpacity(0.35 * (1.0 - blinkValue))
            ..style = PaintingStyle.fill,
        );
      }

      if (s.done) {
        final Path p = Path()
          ..moveTo(s.pos.dx - 5, s.pos.dy)
          ..lineTo(s.pos.dx - 1, s.pos.dy + 4)
          ..lineTo(s.pos.dx + 6, s.pos.dy - 4);
        canvas.drawPath(
          p,
          Paint()
            ..color = Colors.white
            ..strokeWidth = 1.w
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round,
        );
      }

      final double bottomFontSize = 11.sp;
      // Very strict text width constraint - use 60% of step spacing
      final double maxLabelWidth = (stepSpacing * 0.6).clamp(25.w, 70.w);
      // Truncate label text if too long
      String labelText = s.label;
      final TextPainter testLabelTp = TextPainter(
        text: TextSpan(text: labelText, style: labelStyle.copyWith(fontSize: bottomFontSize)),
        textDirection: TextDirection.ltr,
      )..layout();
      if (testLabelTp.width > maxLabelWidth) {
        while (labelText.length > 1) {
          final testText = labelText.substring(0, labelText.length - 1) + '...';
          final tp = TextPainter(
            text: TextSpan(text: testText, style: labelStyle.copyWith(fontSize: bottomFontSize)),
            textDirection: TextDirection.ltr,
          )..layout();
          if (tp.width <= maxLabelWidth) {
            labelText = testText;
            break;
          }
          labelText = labelText.substring(0, labelText.length - 1);
        }
      }
      
      final TextPainter bottomTp = TextPainter(
        text: TextSpan(
          text: labelText,
          style: labelStyle.copyWith(
            color: s.isDisabled
                ? const Color(0xffA0A0A0)
                : (s.done ? pink : (s.isOverdue ? Colors.red : const Color(0xffA0A0A0))),
            fontSize: bottomFontSize,
            fontWeight: s.isOverdue ? FontWeight.w700 : FontWeight.w700, // Bold for all
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();

      // Very strict bounds checking - ensure text stays centered and within step bounds
      final double halfWidth = bottomTp.width / 2;
      final double stepLeftBound = s.pos.dx - stepSpacing / 2 + 5.w; // Add small padding
      final double stepRightBound = s.pos.dx + stepSpacing / 2 - 5.w; // Add small padding
      final double labelX = (s.pos.dx - halfWidth).clamp(stepLeftBound, stepRightBound - bottomTp.width);
      
      // Background rect removed to avoid white block artifacts behind labels
      bottomTp.paint(
        canvas,
        Offset(
          labelX,
          s.pos.dy + radius + 12 - bottomTp.height / 2,
        ),
      );
      
      // Show elapsed time below label if step is overdue
      if (!s.isDisabled && s.isOverdue && s.elapsedTimeText != null && s.elapsedTimeText!.isNotEmpty) {
        // Increased text width constraint for larger time text
        final double maxTimeWidth = (stepSpacing * 0.75).clamp(30.w, 90.w);
        // Truncate time text if too long
        String timeText = s.elapsedTimeText!;
        final double timeFontSize = 12.sp; // Larger font size
        final TextPainter testTimeTp = TextPainter(
          text: TextSpan(text: timeText, style: labelStyle.copyWith(fontSize: timeFontSize, fontWeight: FontWeight.w700)),
          textDirection: TextDirection.ltr,
        )..layout();
        if (testTimeTp.width > maxTimeWidth) {
          while (timeText.length > 1) {
            final testText = timeText.substring(0, timeText.length - 1) + '...';
            final tp = TextPainter(
              text: TextSpan(text: testText, style: labelStyle.copyWith(fontSize: timeFontSize, fontWeight: FontWeight.w700)),
              textDirection: TextDirection.ltr,
            )..layout();
            if (tp.width <= maxTimeWidth) {
              timeText = testText;
              break;
            }
            timeText = timeText.substring(0, timeText.length - 1);
          }
        }
        
        final TextPainter timeTp = TextPainter(
          text: TextSpan(
            text: timeText,
            style: labelStyle.copyWith(
              color: Colors.red[700] ?? Colors.red, // Darker red for better visibility
              fontSize: timeFontSize, // Larger font size
              fontWeight: FontWeight.w700, // Bold
            ),
          ),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        )..layout();
        
        // Very strict bounds checking - ensure text stays centered and within step bounds
        final double halfWidth = timeTp.width / 2;
        final double stepLeftBound = s.pos.dx - stepSpacing / 2 + 5.w; // Add small padding
        final double stepRightBound = s.pos.dx + stepSpacing / 2 - 5.w; // Add small padding
        final double timeX = (s.pos.dx - halfWidth).clamp(stepLeftBound, stepRightBound - timeTp.width);
        
        timeTp.paint(
          canvas,
          Offset(
            timeX,
            s.pos.dy + radius + 12 + bottomTp.height + 4 - timeTp.height / 2,
          ),
        );
      }
    }
  }

  void _drawPathSegment(
      Path path,
      List<Offset> points,
      int startIdx,
      int endIdx,
      ) {
    if (startIdx >= endIdx || points.isEmpty) return;

    final List<Offset> segmentPoints = points.sublist(startIdx, endIdx);
    if (segmentPoints.isEmpty) return;
    path.moveTo(segmentPoints.first.dx, segmentPoints.first.dy);

    final double radius = 15.r; // Increased for more rounded corners
    bool _same(Offset a, Offset b) => (a.dx - b.dx).abs() < 0.1 && (a.dy - b.dy).abs() < 0.1;
    for (int i = 1; i < segmentPoints.length; i++) {
      final Offset prev = segmentPoints[i - 1];
      final Offset curr = segmentPoints[i];
      Offset? next;
      if (i < segmentPoints.length - 1) {
        int j = i + 1;
         while (j < segmentPoints.length - 1 && _same(segmentPoints[j], curr)) {
          j++;
        }
        next = segmentPoints[j];
      } else {
        next = null;
      }

      if (next == null) {
        path.lineTo(curr.dx, curr.dy);
        continue;
      }

      final Offset toCurrent = Offset(curr.dx - prev.dx, curr.dy - prev.dy);
      final Offset toNext = Offset(next.dx - curr.dx, next.dy - curr.dy);

      final double toCurrentLen = math.sqrt(toCurrent.dx * toCurrent.dx + toCurrent.dy * toCurrent.dy);
      final double toNextLen = math.sqrt(toNext.dx * toNext.dx + toNext.dy * toNext.dy);
      if (toCurrentLen == 0 || toNextLen == 0) {
        path.lineTo(curr.dx, curr.dy);
        continue;
      }
// lmdb gbn r
      final Offset toCurrentNorm = Offset(toCurrent.dx / toCurrentLen, toCurrent.dy / toCurrentLen);
      final Offset toNextNorm = Offset(toNext.dx / toNextLen, toNext.dy / toNextLen);
      final double dot = toCurrentNorm.dx * toNextNorm.dx + toCurrentNorm.dy * toNextNorm.dy;

      if (dot > 0.99) {
        // Straight line - no curve needed
        path.lineTo(curr.dx, curr.dy);
        continue;
      }

      // Use curves only at corners, with reasonable radius
      final double useRadius = math.min(radius, math.min(toCurrentLen / 2, toNextLen / 2));
      final Offset beforeTurn = Offset(curr.dx - toCurrentNorm.dx * useRadius, curr.dy - toCurrentNorm.dy * useRadius);
      final Offset afterTurn = Offset(curr.dx + toNextNorm.dx * useRadius, curr.dy + toNextNorm.dy * useRadius);

      path.lineTo(beforeTurn.dx, beforeTurn.dy);
      path.quadraticBezierTo(curr.dx, curr.dy, afterTurn.dx, afterTurn.dy);
    }
  }

  @override
  bool shouldRepaint(covariant SnakePainter old) {
    if (old.maxWidth != maxWidth) return true;
    if (old.animationValue != animationValue) return true;
    if (old.blinkIndexOverride != blinkIndexOverride) return true;
    if (old.steps.length != steps.length) return true;
    // Repaint when any step's done flag, topLabel, isOverdue, or elapsedTimeText changes (UI/state updates)
    final oldDone = old.steps.map((s) => s.done).toList(growable: false);
    final newDone = steps.map((s) => s.done).toList(growable: false);
    if (!listEquals(oldDone, newDone)) return true;
    final oldTop = old.steps.map((s) => s.topLabel).toList(growable: false);
    final newTop = steps.map((s) => s.topLabel).toList(growable: false);
    if (!listEquals(oldTop, newTop)) return true;
    final oldOverdue = old.steps.map((s) => s.isOverdue).toList(growable: false);
    final newOverdue = steps.map((s) => s.isOverdue).toList(growable: false);
    if (!listEquals(oldOverdue, newOverdue)) return true;
    final oldDisabled = old.steps.map((s) => s.isDisabled).toList(growable: false);
    final newDisabled = steps.map((s) => s.isDisabled).toList(growable: false);
    if (!listEquals(oldDisabled, newDisabled)) return true;
    final oldElapsed = old.steps.map((s) => s.elapsedTimeText).toList(growable: false);
    final newElapsed = steps.map((s) => s.elapsedTimeText).toList(growable: false);
    if (!listEquals(oldElapsed, newElapsed)) return true;
    return false;
  }
}
