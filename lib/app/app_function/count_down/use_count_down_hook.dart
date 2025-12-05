import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CountdownResult {
  final int days;
  final int hours;
  final int minutes;
  final int seconds;
  final int milliseconds;

  CountdownResult({
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
    required this.milliseconds,
  });
}

CountdownResult useIncrementalCountdown(
    BuildContext context, DateTime startTime) {
  return use(_IncrementalCountdownHook(startTime));
}

CountdownResult useDecrementalCountdown(
    BuildContext context, DateTime startTime) {
  return use(_DecrementalCountdownHook(startTime));
}

class _IncrementalCountdownHook extends Hook<CountdownResult> {
  final DateTime startTime;

  _IncrementalCountdownHook(this.startTime);

  @override
  _IncrementalCountdownHookState createState() =>
      _IncrementalCountdownHookState();
}

class _IncrementalCountdownHookState
    extends HookState<CountdownResult, _IncrementalCountdownHook> {
  late Timer _timer;
  late DateTime _start;

  @override
  void initHook() {
    _start = hook.startTime;
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {});
    });
    super.initHook();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  CountdownResult build(BuildContext context) {
    Duration elapsedDuration = DateTime.now().difference(_start);
    return CountdownResult(
      days: elapsedDuration.inDays,
      hours: elapsedDuration.inHours.remainder(24),
      minutes: elapsedDuration.inMinutes.remainder(60),
      seconds: elapsedDuration.inSeconds.remainder(60),
      milliseconds: elapsedDuration.inMilliseconds.remainder(1000),
    );
  }
}

class _DecrementalCountdownHook extends Hook<CountdownResult> {
  final DateTime startTime;

  _DecrementalCountdownHook(this.startTime);

  @override
  _DecrementalCountdownHookState createState() =>
      _DecrementalCountdownHookState();
}

class _DecrementalCountdownHookState
    extends HookState<CountdownResult, _DecrementalCountdownHook> {
  late Timer _timer;
  late DateTime _start;

  @override
  void initHook() {
    _start = hook.startTime;
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {});
    });
    super.initHook();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  CountdownResult build(BuildContext context) {
    Duration remainingDuration = _start.difference(DateTime.now());
    // Ensure the remaining duration doesn't go below zero
    remainingDuration = Duration(
        seconds:
            remainingDuration.inSeconds.clamp(0, double.maxFinite.toInt()));

    return CountdownResult(
      days: remainingDuration.inDays,
      hours: remainingDuration.inHours.remainder(24),
      minutes: remainingDuration.inMinutes.remainder(60),
      seconds: remainingDuration.inSeconds.remainder(60),
      milliseconds: remainingDuration.inMilliseconds.remainder(1000),
    );
  }
}
