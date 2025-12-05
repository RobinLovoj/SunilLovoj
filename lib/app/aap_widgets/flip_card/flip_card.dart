export 'flip_card_controller.dart';
export 'flip_card_state.dart';
export 'flip_card_hooks.dart';
export 'flip_card_enums.dart';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card_transition.dart';
import 'flip_card_controller.dart';
import 'flip_card_hooks.dart';
import 'flip_card_enums.dart';

class FlipCard extends HookWidget {
  const FlipCard({
    super.key,
    required this.front,
    required this.back,
    this.duration = const Duration(milliseconds: 500),
    this.onFlip,
    this.onFlipDone,
    this.direction = Axis.horizontal,
    this.controller,
    this.flipOnTouch = true,
    this.alignment = Alignment.center,
    this.fill = Fill.none,
    this.initialSide = CardSide.front,
    this.autoFlipDuration,
  });

  final Widget front;
  final Widget back;
  final Duration duration;
  final VoidCallback? onFlip;
  final void Function(CardSide side)? onFlipDone;
  final Axis direction;
  final FlipCardController? controller;
  final bool flipOnTouch;
  final Alignment alignment;
  final Fill fill;
  final CardSide initialSide;
  final Duration? autoFlipDuration;

  @override
  Widget build(BuildContext context) {
    final flipCardState = useFlipCardState(
      controller: controller,
      duration: duration,
      initialSide: initialSide,
      autoFlipDuration: autoFlipDuration,
    );

    return FlipCardTransition(
      front: front,
      back: back,
      animation: flipCardState.animationController,
      direction: direction,
      fill: fill,
      alignment: alignment,
      flipOnTouch: flipOnTouch,
      onFlip: () {
        onFlip?.call();
        flipCardState.flip();
        onFlipDone?.call(flipCardState.getOppositeSide());
      },
    );
  }
}
