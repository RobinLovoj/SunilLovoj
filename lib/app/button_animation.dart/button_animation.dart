import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ShrinkButton extends HookWidget {
  final Widget child;
  final VoidCallback onPressed;

  final double shrinkScale;

  ShrinkButton({
    required this.child,
    required this.onPressed,
    this.shrinkScale = 0.8,
  });

  @override
  Widget build(BuildContext context) {
    final _controller = useAnimationController(duration: Duration(milliseconds: 150));
    return GestureDetector(
      onTap: () {
        _controller.forward();
        Future.delayed(Duration(milliseconds: 150), () {
          _controller.reverse();
          onPressed();
        });
      },
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 1.0,
          end: shrinkScale,
        ).animate(_controller),
        child: child,
      ),
    );
  }
}
