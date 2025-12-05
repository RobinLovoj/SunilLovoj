import 'package:flutter/material.dart';

enum CardSide { front, back }

enum Fill { none, front, back }

extension CardSideExtension on CardSide {
  static CardSide fromAnimationStatus(AnimationStatus status) {
    return status == AnimationStatus.completed || status == AnimationStatus.forward ? CardSide.back : CardSide.front;
  }

  CardSide get opposite {
    return this == CardSide.front ? CardSide.back : CardSide.front;
  }
}
