// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../../app/app_svg_images/svg_images.dart';

List<List<SettingList>> saleSettingItems = [
  [
    SettingList(image: SvgImages.setUsers, title: 'Customer'),
    SettingList(image: SvgImages.setReport, title: 'report'),
    SettingList(image: SvgImages.setCoupons, title: 'couponstax'),
  ],
  [
    SettingList(image: SvgImages.setFabric, title: 'fabric'),
    SettingList(image: SvgImages.radyMadeSet, title: 'readymade'),
    SettingList(image: SvgImages.readyMade, title: 'accessories'),
  ],
  [
    SettingList(image: SvgImages.setlang, title: 'language'),
    SettingList(image: SvgImages.setCurency, title: 'currency'),
    SettingList(image: SvgImages.DashBoard, title: 'notification'),
  ],
  [
    SettingList(image: SvgImages.setComplain, title: 'support'),
    SettingList(image: SvgImages.setUpgradePlan, title: 'upgradeplan'),
    SettingList(image: SvgImages.setHelp, title: 'help'),
    SettingList(image: SvgImages.setAboutUs, title: 'aboutus'),
  ],
];

class SettingList {
  String? title;
  String image;
  SettingList({
    this.title,
    required this.image,
  });
}
