// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthUiModel {
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? isFirstOtp;
  final bool? isLastOtp;
  final FocusNode? focusNode;
  final BuildContext? context;
  final void Function()? onTap;

  final String? Function(String?)? validator;

  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  const AuthUiModel({
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.prefixIcon,
    this.onChanged,
    this.inputFormatters,
    this.validator,
    this.isFirstOtp = false,
    this.isLastOtp = false,
    this.onTap,
    this.focusNode,
    this.context,
  });
}
