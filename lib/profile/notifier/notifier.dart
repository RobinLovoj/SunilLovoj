import 'package:flutter/material.dart';

class Notifier extends ChangeNotifier {
  static ValueNotifier<bool> _valueNotifier = ValueNotifier(false);
  static ValueNotifier<bool> _newPassword = ValueNotifier(false);

  ValueNotifier<bool> oldPassword() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _valueNotifier.notifyListeners();
    });
    return _valueNotifier;
  }

  ValueNotifier<bool> newPassword() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _newPassword.notifyListeners();
    });
    return _newPassword;
  }
}
