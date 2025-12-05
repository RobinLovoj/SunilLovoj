import 'package:flutter/material.dart';

class PopOverMenuItem {
  final String value;
  final String? title;
  final String? subTitle;
  final Widget? prefix;
  final Widget? suffix;

  PopOverMenuItem({
    required this.value,
    this.title,
    this.subTitle = '',
    this.prefix,
    this.suffix,
  });
}
