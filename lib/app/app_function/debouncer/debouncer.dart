import 'dart:async';

import 'package:flutter/foundation.dart';

class Debounced {
  final int milliseconds;
  Timer? _timer;
  Debounced({int? milliseconds}) : milliseconds = milliseconds ?? 1000;

  /// Runs the given [action] after the delay period, cancelling any pending executions.
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  /// Cancels any pending debounced execution.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Whether there's a pending debounced execution.
  bool get isPending => _timer?.isActive ?? false;

  /// Disposes the debouncer and cancels any pending execution.
  /// Should be called when the debouncer is no longer needed.
  void dispose() {
    cancel();
  }
}
