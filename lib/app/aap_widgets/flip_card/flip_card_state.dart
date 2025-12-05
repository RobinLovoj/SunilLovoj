import 'package:flutter/material.dart';
import 'flip_card_enums.dart';

class FlipCardState {
  final AnimationController animationController;
  bool _disposed = false;

  FlipCardState(this.animationController);

  Future<void> flip({CardSide? targetSide}) async {
    if (_disposed || !animationController.isAnimating) {
      if (_disposed) return;

      targetSide ??= getOppositeSide();

      await (targetSide == CardSide.front ? animationController.reverse() : animationController.forward());
    }
  }

  void flipWithoutAnimation([CardSide? targetSide]) {
    if (_disposed) return;

    animationController.stop();
    targetSide ??= getOppositeSide();
    animationController.value = targetSide == CardSide.front ? 0.0 : 1.0;
  }

  CardSide getOppositeSide() {
    if (_disposed) return CardSide.front;

    return animationController.status == AnimationStatus.completed ? CardSide.front : CardSide.back;
  }

  Future<void> skew(double target, {Duration? duration, Curve? curve}) async {
    if (_disposed) return;

    assert(target >= 0 && target <= 1);

    final animation = animationController.animateTo(
      target,
      duration: duration,
      curve: curve ?? Curves.linear,
    );

    await animation.orCancel;
  }

  Future<void> hint({
    double target = 0.2,
    Duration? duration,
    Curve curveTo = Curves.easeInOut,
    Curve curveBack = Curves.easeInOut,
  }) async {
    if (_disposed || animationController.status != AnimationStatus.dismissed) return;

    duration ??= animationController.duration!;
    final halfDuration = Duration(milliseconds: duration.inMilliseconds ~/ 2);

    await animationController
        .animateTo(
          target,
          duration: halfDuration,
          curve: curveTo,
        )
        .orCancel;

    await animationController
        .animateBack(
          0,
          duration: halfDuration,
          curve: curveBack,
        )
        .orCancel;
  }

  void dispose() {
    if (!_disposed) {
      _disposed = true;
   
    }
  }

  bool get isDisposed => _disposed;
}
