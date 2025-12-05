import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

List<List<SettingHelper>> generalSet = [
  [
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setProfile,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'profile',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setUsers,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'Customer',
    ),

    // SettingHelper(image: (isTablet)=> SvgImages.setAccount, title: (isTablet)=> 'accounts'),

    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.notificationLogo,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'notification',
    ),
    // SettingHelper(
    // image: (isTablet)=> Icon(MaterialCommunityIcons.finance, color: AppColor.pinkButton.withValues(alpha: 0.8)), title: (isTablet)=> 'Finance'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.settlement), title: (isTablet)=> 'settlement'),
    SettingHelper(
      image: (isTablet) => Icon(
        Feather.trash_2,
        size: isTablet ? 36.sp : 24.sp,
        color: AppColor.pinkButton.withValues(alpha: 0.8),
      ),
    title: 'Order Bin',
    ),

    SettingHelper(
      image: (isTablet) => Icon(
        Feather.user,
        size: isTablet ? 36.sp : 24.sp,
        color: AppColor.pinkButton.withValues(alpha: 0.8),
      ),
    title: 'users',
    ),
    // SettingHelper(
    //     image: (isTablet)=> Icon(Feather.user, color: AppColor.pinkButton.withValues(alpha: 0.8)),
    //     title: (isTablet)=> 'Expenses'),
  ],
  [
    SettingHelper(
      image: (isTablet) => ReusableImage(
        assetsImageName: PngImages.setQuickOrder,
        reusableImageType: ReusableImageType.Assets,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        boxFit: BoxFit.contain,
      ),
    title: 'Quick Order',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setFabric,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'fabric',
    ),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setAccessories), title: (isTablet)=> 'factory'),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.radyMadeSet,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'readymade',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.readyMade,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'accessories',
    ),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.set3DStoreSetup), title: (isTablet)=> '3D View'),
  ],
  [
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setlovojSetUp,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'lovojsetup',
    ),
    // SettingHelper(image: (isTablet)=> Icon(Feather.globe, color: AppColor.pinkButton.withValues(alpha: 0.8)), title: (isTablet)=> 'website'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setlang), title: (isTablet)=> 'language'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCurency), title: (isTablet)=> 'currency'),
    SettingHelper(
      image: (isTablet) => ReusableImage(
        assetsImageName: PngImages.paymentSetup,
        reusableImageType: ReusableImageType.Assets,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        boxFit: BoxFit.contain,
      ),
    title: 'paymentsetup',
    ),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCatloag), title: (isTablet)=> 'catalog'),
  ],
  // [
  //   SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setReport), title: (isTablet)=> 'report'),
  //   SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCoupons), title: (isTablet)=> 'couponstax'),
  // SettingHelper(
  //     image: (isTablet)=> Icon(
  //       Feather.upload_cloud,
  //       size: isTablet ? 36.sp : 24.sp,
  //       color: AppColor.pinkButton,
  //     ),
  //     title: (isTablet)=> 'upload_vedio')
  // ],
  [
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setComplain), title: (isTablet)=> 'support'),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setHelp,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'help',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setAboutUs,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'aboutus',
    ),
    SettingHelper(
      image: (isTablet) => Icon(
        MaterialIcons.security,
        color: AppColor.pinkButton.withValues(alpha: 0.7),
        size: isTablet ? 36.sp : 24.sp,
      ),
    title: 'permission',
    ),
  ],
];

List<List<SettingHelper>> fabricgeneralSet = [
  [
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setProfile,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'profile',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setUsers,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'Customer',
    ),

    // SettingHelper(image: (isTablet)=> SvgImages.setAccount, title: (isTablet)=> 'accounts'),

    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.notificationLogo,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'notification',
    ),
    // SettingHelper(
    // image: (isTablet)=> Icon(MaterialCommunityIcons.finance, color: AppColor.pinkButton.withValues(alpha: 0.8)), title: (isTablet)=> 'Finance'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.settlement), title: (isTablet)=> 'settlement'),
    SettingHelper(
      image: (isTablet) => Icon(
        Feather.trash_2,
        size: isTablet ? 36.sp : 24.sp,
        color: AppColor.pinkButton.withValues(alpha: 0.8),
      ),
    title: 'Order Bin',
    ),

    SettingHelper(
      image: (isTablet) => Icon(
        Feather.user,
        size: isTablet ? 36.sp : 24.sp,
        color: AppColor.pinkButton.withValues(alpha: 0.8),
      ),
    title: 'users',
    ),
    // SettingHelper(
    //     image: (isTablet)=> Icon(Feather.user, color: AppColor.pinkButton.withValues(alpha: 0.8)),
    //     title: (isTablet)=> 'Expenses'),
  ],
  [
    SettingHelper(
      image: (isTablet) => ReusableImage(
        assetsImageName: PngImages.setQuickOrder,
        reusableImageType: ReusableImageType.Assets,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        boxFit: BoxFit.contain,
      ),
    title: 'Quick Order',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setFabric,
        height: isTablet ? 36.w : 24.w,
        width: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'fabric',
    ),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setAccessories), title: (isTablet)=> 'factory'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.radyMadeSet), title: (isTablet)=> 'readymade'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.readyMade), title: (isTablet)=> 'accessories'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.set3DStoreSetup), title: (isTablet)=> '3D View'),
  ],
  [
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setlovojSetUp), title: (isTablet)=> 'lovojsetup'),
    // SettingHelper(image: (isTablet)=> Icon(Feather.globe, color: AppColor.pinkButton.withValues(alpha: 0.8)), title: (isTablet)=> 'website'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setlang), title: (isTablet)=> 'language'),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCurency), title: (isTablet)=> 'currency'),
    SettingHelper(
      image: (isTablet) => ReusableImage(
        assetsImageName: PngImages.paymentSetup,
        reusableImageType: ReusableImageType.Assets,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        boxFit: BoxFit.contain,
      ),
    title: 'paymentsetup',
    ),
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCatloag), title: (isTablet)=> 'catalog'),
  ],
  // [
  //   SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setReport), title: (isTablet)=> 'report'),
  //   SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setCoupons), title: (isTablet)=> 'couponstax'),
  // SettingHelper(
  //     image: (isTablet)=> Icon(
  //       Feather.upload_cloud,
  //       size: isTablet ? 36.sp : 24.sp,
  //       color: AppColor.pinkButton,
  //     ),
  //     title: (isTablet)=> 'upload_vedio')
  // ],
  [
    // SettingHelper(image: (isTablet)=> ReusableSvg(imageName: SvgImages.setComplain), title: (isTablet)=> 'support'),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setHelp,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'help',
    ),
    SettingHelper(
      image: (isTablet) => ReusableSvg(
        imageName: SvgImages.setAboutUs,
        width: isTablet ? 36.w : 24.w,
        height: isTablet ? 36.w : 24.w,
        fit: BoxFit.contain,
      ),
    title: 'aboutus',
    ),
    SettingHelper(
      image: (isTablet) => Icon(
        MaterialIcons.security,
        color: AppColor.pinkButton.withValues(alpha: 0.7),
        size: isTablet ? 36.sp : 24.sp,
      ),
    title: 'permission',
    ),
  ],
];

class SettingHelper {
  String?  title;
  Widget Function(bool isTablet) image;

  SettingHelper({
    this.title,
    required this.image,
  });
}
