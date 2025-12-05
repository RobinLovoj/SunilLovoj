import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card_enums.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card_state.dart';

class FlipCardController {
  FlipCardState? _state;

  FlipCardState get state {
    assert(_state != null, 'Controller not attached to any FlipCard');
    return _state!;
  }

  set state(FlipCardState? value) => _state = value;

  bool get hasState => _state != null;

  Future<void> flip({CardSide? targetSide}) => state.flip(targetSide: targetSide);
  void flipWithoutAnimation([CardSide? targetSide]) => state.flipWithoutAnimation(targetSide);
  Future<void> skew(double target, {Duration? duration, Curve? curve}) =>
      state.skew(target, duration: duration, curve: curve);
  Future<void> hint({
    double target = 0.2,
    Duration? duration,
    Curve curveTo = Curves.easeInOut,
    Curve curveBack = Curves.easeInOut,
  }) =>
      state.hint(target: target, duration: duration, curveTo: curveTo, curveBack: curveBack);
}
