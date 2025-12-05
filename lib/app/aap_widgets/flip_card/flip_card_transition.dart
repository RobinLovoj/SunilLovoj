import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'flip_card_enums.dart';
import 'flip_card_hooks.dart';

class FlipCardTransition extends HookWidget {
  const FlipCardTransition({
    super.key,
    required this.front,
    required this.back,
    required this.animation,
    this.direction = Axis.horizontal,
    this.fill = Fill.none,
    this.alignment = Alignment.center,
    this.flipOnTouch = false,
    this.onFlip,
  });

  final Widget front;
  final Widget back;
  final Animation<double> animation;
  final Axis direction;
  final Fill fill;
  final Alignment alignment;
  final bool flipOnTouch;
  final VoidCallback? onFlip;

  @override
  Widget build(BuildContext context) {
    final currentSide = useCurrentSide(animation);

    final child = _buildFlipContent(currentSide);

    return flipOnTouch
        ? GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: onFlip,
            child: child,
          )
        : child;
  }

  Widget _buildFlipContent(CardSide currentSide) {
    final frontPositioning = fill == Fill.front ? _fill : _noop;
    final backPositioning = fill == Fill.back ? _fill : _noop;

    return Stack(
      alignment: alignment,
      fit: StackFit.passthrough,
      children: [
        frontPositioning(_buildCardSide(child: front, isFront: true, currentSide: currentSide)),
        backPositioning(_buildCardSide(child: back, isFront: false, currentSide: currentSide)),
      ],
    );
  }

  Widget _buildCardSide({
    required Widget child,
    required bool isFront,
    required CardSide currentSide,
  }) {
    final showingFront = currentSide == CardSide.front;
    final shouldIgnorePointer = isFront ? !showingFront : showingFront;

    return IgnorePointer(
      ignoring: shouldIgnorePointer,
      child: FlipTransition(
        animation: isFront ? _frontAnimator.animate(animation) : _backAnimator.animate(animation),
        direction: direction,
        child: child,
      ),
    );
  }

  static final _frontAnimator = TweenSequence([
    TweenSequenceItem(
      tween: Tween(begin: 0.0, end: pi / 2).chain(CurveTween(curve: Curves.easeIn)),
      weight: 50.0,
    ),
    TweenSequenceItem(
      tween: ConstantTween<double>(pi / 2),
      weight: 50.0,
    ),
  ]);

  static final _backAnimator = TweenSequence([
    TweenSequenceItem(
      tween: ConstantTween<double>(pi / 2),
      weight: 50.0,
    ),
    TweenSequenceItem(
      tween: Tween(begin: -pi / 2, end: 0.0).chain(CurveTween(curve: Curves.easeOut)),
      weight: 50.0,
    ),
  ]);

  Widget _fill(Widget child) => Positioned.fill(child: child);
  Widget _noop(Widget child) => child;
}

class FlipTransition extends AnimatedWidget {
  const FlipTransition({
    super.key,
    required this.child,
    required this.animation,
    required this.direction,
  }) : super(listenable: animation);

  final Animation<double> animation;
  final Widget child;
  final Axis direction;

  @override
  Widget build(BuildContext context) {
    final transform = Matrix4.identity()
      ..setEntry(3, 2, 0.001)
      ..rotateX(direction == Axis.vertical ? animation.value : 0.0)
      ..rotateY(direction == Axis.horizontal ? animation.value : 0.0);

    return Transform(
      transform: transform,
      alignment: FractionalOffset.center,
      filterQuality: FilterQuality.none,
      child: child,
    );
  }
}
