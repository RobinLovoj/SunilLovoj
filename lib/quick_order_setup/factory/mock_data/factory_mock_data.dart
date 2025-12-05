import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

List<SeeDetailsList> seeDetailsList = [
  SeeDetailsList(
    image: Icon(
      Feather.settings,
      color: Colors.white,
      size: 24.sp,
    ),
    title: 'Update Products',
  ),
  SeeDetailsList(
    image: Icon(
      Ionicons.copy_outline,
      color: Colors.white,
      size: 24.sp,
    ),
    title: 'Order History',
  ),
  SeeDetailsList(
    image: Icon(
      Octicons.credit_card,
      color: Colors.white,
      size: 24.sp,
    ),
    title: 'Payment History',
  ),
  SeeDetailsList(
    image: Icon(
      Entypo.text_document,
      color: Colors.white,
      size: 24.sp,
    ),
    title: 'Settlement',
  ),
];

class SeeDetailsList {
  String title;
  Widget image;
  void Function()? onTa;
  SeeDetailsList({
    required this.title,
    required this.image,
  });
}
