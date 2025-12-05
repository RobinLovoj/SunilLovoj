import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

List<QuickOrderList> quickOrder = [
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.customer,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Customer',
  ),
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.products,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Products',
  ),
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.alteration,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Alteration',
  ),
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.tape,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Measurement & Instruction',
  ),
  // QuickOrderList(
  //   image: SvgPicture.asset(
  //     SvgImages.specialInstructions,
  //     width: 24.w,
  //     height: 24.h,
  //   ),
  //   title: 'Special Instructions',
  // ),
  // QuickOrderList(
  //   image: SvgPicture.asset(
  //     SvgImages.contract,
  //     width: 24.w,
  //     height: 24.h,
  //   ),
  //   title: 'Contrast',
  // ),
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.readyMade,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Readymade & Accessories',
  ),
  QuickOrderList(
    image: SvgPicture.asset(
      SvgImages.billInvoice,
      width: 22.w,
      height: 22.h,
    ),
    title: 'Bill & Invoice',
  ),
];

class QuickOrderList {
  String? title;
  Widget image;
  void Function()? onTa;
  QuickOrderList({
    this.title,
    required this.image,
  });
}
