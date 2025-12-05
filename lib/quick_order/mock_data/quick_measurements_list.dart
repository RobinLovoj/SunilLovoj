// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

ValueNotifier<List<QuickMeasurementsList>> measurementsStyle = ValueNotifier([
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703746622848.png",
    title: 'Neck',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703747615904.png",
    title: 'Shoulder Width',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703747665001.png",
    title: 'Armhole',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703748276255.png",
    title: 'Sleeve Length',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703748738402.png",
    title: 'Bicep',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703746532556.png",
    title: 'Chest',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703753811840.png",
    title: 'Wrist',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703753977348.png",
    title: 'Waist',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703754079950.png",
    title: 'Hips',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703758061250.png",
    title: 'Inseam',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703758371033.png",
    title: 'Outseam',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703758578087.png",
    title: 'Thigh',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703758858154.png",
    title: 'Knee',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703759395323.png",
    title: 'Calf',
  ),

  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703760824337.png",
    title: 'Waist (High Rise)',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703760872915.png",
    title: 'Pant Waist (Normal Rise)',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703760932714.png",
    title: 'Hips (Low Rise)',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703761119228.png",
    title: 'Ankle',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703761190147.png",
    title: 'Crotch (Front)',
  ),
  QuickMeasurementsList(
    image: "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1703761343235.png",
    title: 'Crotch (Back)',
  ),
  //  QuickMeasurementsList(
  //   image: "",
  //   title: '',
  // ),
]);

class QuickMeasurementsList {
  String? id;
  String? title;
  String? image;
  String? size;
  String? alt1;
  String? alt2;
  QuickMeasurementsList({
    this.id,
    this.title,
    required this.image,
    this.size,
    this.alt1,
    this.alt2,
  });
}
