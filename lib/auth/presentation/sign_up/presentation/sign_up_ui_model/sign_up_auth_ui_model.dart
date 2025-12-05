// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SignUpAuthUiModel {
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;

  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  const SignUpAuthUiModel({
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.prefixIcon,
    this.onChanged,
    this.inputFormatters,
    this.validator,
  });
}
