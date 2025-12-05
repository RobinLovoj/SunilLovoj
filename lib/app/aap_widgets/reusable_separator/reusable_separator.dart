import 'dart:math';

import 'package:flutter/material.dart';

class ReusableSeperator extends StatelessWidget {
  const ReusableSeperator({this.height = 1, this.color = Colors.black, this.dashWidth = 10.0, this.padding = 2.0});
  final double height;
  final Color color;
  final double dashWidth;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashHeight = height;
        final dashCount = (boxWidth / (padding * dashWidth)).floor();
        return Flex(
          children: List.generate(dashCount, (_) {
            return Row(
              children: [
                SizedBox(
                  width: dashWidth,
                  height: dashHeight,
                  child: Container(
                    margin: EdgeInsets.only(left: padding),
                    decoration: BoxDecoration(color: color),
                  ),
                ),
              ],
            );
          }),
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
        );
      },
    );
  }
}

class Dash extends StatelessWidget {
  const Dash({
    super.key,
    this.direction = Axis.horizontal,
    this.dashColor = Colors.black,
    this.length = 200,
    this.dashGap = 3,
    this.dashLength = 6,
    this.dashThickness = 1,
    this.dashBorderRadius = 0,
  }) : assert(length > 0, 'Length must be positive');

  final Axis direction;
  final Color dashColor;
  final double length;
  final double dashGap;
  final double dashLength;
  final double dashThickness;
  final double dashBorderRadius;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableLength = direction == Axis.horizontal ? constraints.maxWidth : constraints.maxHeight;
        final effectiveLength = length.isFinite ? min(length, availableLength) : availableLength;
        final effectiveDashLength = max(1.0, dashLength);
        final effectiveDashGap = max(0.0, dashGap);
        final dashCount = effectiveDashGap == 0
            ? 1
            : ((effectiveLength + effectiveDashGap) / (effectiveDashLength + effectiveDashGap)).floor();
        final safeDashCount = min(dashCount, 1000);

        return direction == Axis.horizontal
            ? SizedBox(
                width: effectiveLength,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(safeDashCount, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index == safeDashCount - 1 ? 0 : effectiveDashGap,
                      ),
                      child: Container(
                        width: effectiveDashLength,
                        height: dashThickness,
                        decoration: BoxDecoration(
                          color: dashColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(dashBorderRadius),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              )
            : SizedBox(
                height: effectiveLength,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(safeDashCount, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == safeDashCount - 1 ? 0 : effectiveDashGap,
                      ),
                      child: Container(
                        width: dashThickness,
                        height: effectiveDashLength,
                        decoration: BoxDecoration(
                          color: dashColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(dashBorderRadius),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              );
      },
    );
  }
}
