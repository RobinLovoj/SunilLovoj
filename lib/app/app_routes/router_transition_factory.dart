import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'page_animation_enum.dart';

class RouterTransitionFactory {
  late Animation<double> turns;

  static CustomTransitionPage getTransitionPage(
          {required BuildContext context,
          required GoRouterState state,
          required Widget child,
          required PageAnimationEnum pageAnimation}) =>
      CustomTransitionPage(
          reverseTransitionDuration: Duration(milliseconds: 300),
          key: state.pageKey,
          child: child,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            switch (pageAnimation) {
              case PageAnimationEnum.fade:
                return FadeTransition(opacity: animation, child: child);

              case PageAnimationEnum.flip:
                return RotationTransition(
                  turns: animation.drive(Animatable.fromCallback((p0) => 10)),
                  child: child,
                );
              // case 'fade':

              // case 'rotation':
              //   return RotationTransition(turns: animation, child: child);
              // case 'size':
              //   return SizeTransition(sizeFactor: animation, child: child);
              // case 'scale':
              //   return ScaleTransition(scale: animation, child: child);
              // ignore: no_default_cases
              default:
                return FadeTransition(opacity: animation, child: child);
            }
          },
          transitionDuration: Duration(seconds: 1));
}
