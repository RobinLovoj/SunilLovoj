import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class QuickOrderCustomerList {
  String? title;
  Widget image;

  QuickOrderCustomerList({
    this.title,
    required this.image,
  });
}

class CameraImage {
  String image;
  bool isNetwork;
  CameraImage({
    required this.image,
    required this.isNetwork,
  });
}

List<QuickOrderCustomerList> quickOrderCustomerList = [
  QuickOrderCustomerList(
    image: ReusableSvg(
      imageName: SvgImages.defaultUploadImage,
      fit: BoxFit.none,
    ),
    title: 'Front',
  ),
  QuickOrderCustomerList(
    image: ReusableSvg(
      imageName: SvgImages.defaultUploadImage,
      fit: BoxFit.none,
    ),
    title: 'Side',
  ),
  QuickOrderCustomerList(
    image: ReusableSvg(
      imageName: SvgImages.defaultUploadImage,
      fit: BoxFit.none,
    ),
    title: 'Back',
  ),
];

class QuickOrderFabricList {
  String? title;
  String? imageUrl;
  String? sytleType;
  String? stylePostion;
  String? postionImage;
  String? fabricImgUrl;
  String? subId;
  QuickOrderFabricList({
    this.title,
    this.imageUrl,
    this.sytleType,
    this.stylePostion = "Default",
    this.postionImage,
    this.fabricImgUrl,
    this.subId,
  });

  @override
  String toString() {
    return '{title: $title, imageUrl: $imageUrl, sytleType: $sytleType, stylePostion: $stylePostion, postionImage: $postionImage, fabricImgUrl: $fabricImgUrl, subId: $subId}';
  }
}
