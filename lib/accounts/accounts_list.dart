import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../app/app_svg_images/svg_images.dart';

List<AccountsList> accountsList = [
  AccountsList(
      image: SvgPicture.asset(
        SvgImages.customer,
      ),
      title: 'My Store'),
  AccountsList(
      image: SvgPicture.asset(
        SvgImages.products,
      ),
      title: 'Fabric Marketpalce'),
  AccountsList(
      image: SvgPicture.asset(
        SvgImages.measurements,
      ),
      title: 'Marketplace'),
  AccountsList(
      image: SvgPicture.asset(
        SvgImages.specialInstructions,
      ),
      title: 'Accessories Marketplace'),
  AccountsList(
      image: SvgPicture.asset(
        SvgImages.contract,
      ),
      title: 'Lovoj'),
];

class AccountsList {
  String? title;
  Widget image;
  void Function()? onTa;
  AccountsList({
    this.title,
    required this.image,
  });
}
