import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../app/app_svg_images/svg_images.dart';

List<ReportsList> reportsList = [
  ReportsList(
      image: SvgPicture.asset(
        SvgImages.customer,
      ),
      title: 'Customer'),
  ReportsList(
      image: SvgPicture.asset(
        SvgImages.products,
      ),
      title: 'Sales & Orders'),
  ReportsList(
      image: SvgPicture.asset(
        SvgImages.measurements,
      ),
      title: 'Store Fabric Inventory'),
  ReportsList(
      image: SvgPicture.asset(
        SvgImages.specialInstructions,
      ),
      title: 'Fabric Supplier Inventory'),
];

class ReportsList {
  String? title;
  Widget image;
  void Function()? onTap;

  ReportsList({
    this.title,
    required this.image,
  });
}
