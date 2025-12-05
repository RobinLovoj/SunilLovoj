import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card_controller.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card_enums.dart';
import 'flip_card_state.dart';

FlipCardController useFlipCardController() {
  return use(_FlipCardControllerHook());
}

class _FlipCardControllerHook extends Hook<FlipCardController> {
  @override
  _FlipCardControllerHookState createState() => _FlipCardControllerHookState();
}

class _FlipCardControllerHookState extends HookState<FlipCardController, _FlipCardControllerHook> {
  late final FlipCardController _controller;

  @override
  void initHook() {
    super.initHook();
    _controller = FlipCardController();
  }

  @override
  FlipCardController build(BuildContext context) => _controller;

  @override
  void dispose() {
    // Check if the controller still has a state before trying to dispose it
    // This prevents the assertion error when the state is already null
    if (_controller.hasState && !_controller.state.isDisposed) {
      _controller.state.dispose();
    }
    super.dispose();
  }
}

FlipCardState useFlipCardState({
  required FlipCardController? controller,
  required Duration duration,
  required CardSide initialSide,
  Duration? autoFlipDuration,
}) {
  final animationController = useAnimationController(
    duration: duration,
    initialValue: initialSide == CardSide.front ? 0.0 : 1.0,
  );

  final flipCardState = useMemoized(() => FlipCardState(animationController));

  useEffect(() {
    controller?.state = flipCardState;
    return () {
      if (controller != null && controller.hasState) {
        controller.state = null;
      }
    };
  }, [controller]);

  useEffect(() {
    if (autoFlipDuration != null) {
      Future.delayed(autoFlipDuration, flipCardState.flip);
    }
    return null;
  }, [autoFlipDuration]);

  return flipCardState;
}

CardSide useCurrentSide(Animation<double> animation) {
  final side = useState(CardSideExtension.fromAnimationStatus(animation.status));

  useEffect(() {
    void listener(AnimationStatus status) {
      side.value = CardSideExtension.fromAnimationStatus(status);
    }

    animation.addStatusListener(listener);
    return () => animation.removeStatusListener(listener);
  }, [animation]);

  return side.value;
}
