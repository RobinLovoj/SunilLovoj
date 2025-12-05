import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Custom hook to create a GlobalKey for Form
GlobalKey<FormState> useFormKey() {
  return use(const _FormKeyHook());
}

class _FormKeyHook extends Hook<GlobalKey<FormState>> {
  const _FormKeyHook();

  @override
  _FormKeyHookState createState() => _FormKeyHookState();
}

class _FormKeyHookState extends HookState<GlobalKey<FormState>, _FormKeyHook> {
  late final GlobalKey<FormState> _formKey;

  @override
  void initHook() {
    _formKey = GlobalKey<FormState>();
  }

  @override
  GlobalKey<FormState> build(BuildContext context) => _formKey;
}
