import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/quality_control/model/qc_alteration_mode.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';
import 'package:lovoj/quality_control/widget/qc_contrast.dart';
import 'package:lovoj/quality_control/widget/qc_measurement.dart';
import 'package:lovoj/quality_control/widget/qc_special_instructions_widget.dart';
import 'package:lovoj/quality_control/widget/qc_style_preview.dart';

class QualityControlProductItem {
  final String? task;
  final String? status;
  final String imageUrl;
  final String productName;
  final String? fabricMaterial;
  final String? fabricQuantity;
  final String? quanityType;
  final ReusableImageType imageType;
  final String? fabricName;
  final String? pId;
  final String? deliveryDate;
  final String? orderId;

  QualityControlProductItem({
    required this.imageUrl,
    this.task,
    this.status,
    required this.productName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quanityType,
    this.imageType = ReusableImageType.File,
    this.fabricName,
    this.pId,
    this.deliveryDate,
    this.orderId,
  });
}

List<QualityControlProductItem> qualityControlProductList = [
  QualityControlProductItem(
    orderId: '4325',
    deliveryDate: '26-11-23',
    pId: 'D105/4325/1',
    task: 'Task1',
    status: "Not Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    productName: "Shirt",
    fabricName: "Cotton",
    fabricMaterial: "Cotton",
    fabricQuantity: "23",
  ),
  QualityControlProductItem(
    orderId: '32415',
    deliveryDate: '01-12-23',
    pId: 'D107/4375/3',
    task: 'Task2',
    status: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    fabricName: "Rayon",
    productName: "pant",
    fabricMaterial: "Silk",
    fabricQuantity: "12",
  ),
];

class QualityContolExpandedList {
  String title;
  final Widget Function(List<IneNotAssignedProductDatum> item, ValueNotifier<QcPassFailModel> model) child;
  QualityContolExpandedList({
    required this.title,
    required this.child,
  });
}

class QCAlterationExpandedList {
  String title;
  final Widget Function(AltreationMeasurementData? mData, AltreationSpecialInstructionData? sData,
      ValueNotifier<QcPassFailModel> model) child;
  QCAlterationExpandedList({
    required this.title,
    required this.child,
  });
}

List<QCAlterationExpandedList> qcAlterationExpandedList = [
  QCAlterationExpandedList(
    title: 'Measurements',
    child: (mData, sData, model) => QCMeasurementPage(
      Data.fromJson(mData?.toJson() ?? {}),
      model,
    ),
  ),
];

List<QualityContolExpandedList> qualityContolExpandedList = [
  QualityContolExpandedList(
    title: 'Style Preview',
    child: (item, model) => QCStylePreview(
      item[0].productData ?? ProductData(),
      model,
    ),
  ),
  QualityContolExpandedList(
    title: 'Measurements',
    child: (item, model) => QCMeasurementPage(
      item[1].measurementData ?? Data(),
      model,
    ),
  ),
  QualityContolExpandedList(
    title: 'Contrast',
    child: (item, model) => QCContrastPage(
      item: item[2].contrastsData ?? ContrastsData(),
      model: model,
    ),
  ),
  QualityContolExpandedList(
    title: 'Special Instructions',
    child: (item, model) => QcSpecialInstructionsWidget(
      item: item[3].specialInstructionData ?? Data(),
      model: model,
    ),
  ),
];

class QCStylePreviewLists {
  final String qCStylePreviewListName;
  final String qCStylePreviewListType;
  final String qCStylePreviewListImage;

  QCStylePreviewLists({
    required this.qCStylePreviewListName,
    required this.qCStylePreviewListType,
    required this.qCStylePreviewListImage,
  });
}

final List<QCStylePreviewLists> qCStylePreviewLists = [
  QCStylePreviewLists(
    qCStylePreviewListName: "Collar",
    qCStylePreviewListType: "Cutaway",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/CategoryImageFiles/1698758456243.png",
  ),
  QCStylePreviewLists(
    qCStylePreviewListName: "Placket",
    qCStylePreviewListType: "Front Placket",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699612819212.png",
  ),
  QCStylePreviewLists(
    qCStylePreviewListName: "Cuff",
    qCStylePreviewListType: "Button Rounded",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/CategoryImageFiles/1698843466123.png",
  ),
  QCStylePreviewLists(
    qCStylePreviewListName: "Sleeves",
    qCStylePreviewListType: "Long Sleeves",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699598209940.png",
  ),
  QCStylePreviewLists(
    qCStylePreviewListName: "Placket",
    qCStylePreviewListType: "Front Placket",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699612819212.png",
  ),
  QCStylePreviewLists(
    qCStylePreviewListName: "Yoke",
    qCStylePreviewListType: "Split Yoke",
    qCStylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699615786720.png",
  ),
];

class QCMeasurement {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  QCMeasurement({required this.title, required this.imageUrl, this.imageWidth = 80, this.imageHeight = 80});
}

List<QCMeasurement> MaleStyle = [
  QCMeasurement(
    title: 'Neck',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/71fa/0275/eabe9863e007d686cc32d652afa84c47?Expires=1699833600&Signature=DvOe5u9EGj23buYrQ3lkUcsi86aNIoRCwAVluFic-KDjUyS4F9eJ7feoCjWNnK4vF6xyCW55hUke7O5Btc2Q4kMoaaBf5cAVHdtUMRuzfiMWM8MLtQDauf1jkqeV4ztlvQzkWcR1hxSOs3BWzAGgvyXQQkwyk8am5yXkMa3gfBLfZ6k~XGZuAHcpTii3Unk3JefepJ82eZ~JLEfwTSjOA2g4mFrqQ0O5QaBWGfhjsy2YIcQF4L38ep0-vnzwcXnSBbLq3i448X~Yox76yLg~TttPVvdHlnbOQnLy3pbTj42nyvlmCCbn8m2rKXg76k9SXe7IBn8oDY5FFr3jnvcL3g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Half Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/eaea/f4c7/e9dbd85f9a3591a9050dbdef62d17fa7?Expires=1699833600&Signature=NV7TT9JE5Ca4Xy0M7Opv8CR21eR1ck-r3CIaKJANrhfaG4YQyMJ1CcqDa6T4b74-pyfiBIdVL4HWjsrBV-1hp9Ise1d6GD1VTxqrHjUqPJ94NWqw5S2CbzDIvfplSw3gyTiVnVXrihdMUTf6sjSNGVtHChIAqb4bgPyIDYBuFpn997JGdsQkEU2GruMB8qY2yNfAo4dMWkdTVg4t1qCODm0KRwllcbuZSyDv19Mudi2JGA~eOHuaAHwgsoZzltYd4MC3BYFHmHo3aIzrpAamtNrmRyEvAwRxVMntKY2rPqWoYTWw0wQvLcx8KnWmg0Aez68hLv63aUYto96Vb2bZSw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Full Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e09f/fcc3/271b419f71f0ba9b8f4154f83e471214?Expires=1699833600&Signature=WC05io7GAfYbdQKL9Famg9t6k-Nf1cfq6VU40an6BDK~vHpJ3zihTxZb0o2Q7iMebBCLUmMmHT-LNqfhh0HgsKen~iaB5dq1tZawp2TEeV8Hol73y3i9QE9cY9gRoJyVqTzENBXYHHqorDyRp7CZKMTrmTv4Vhnzv3NeNy-dycNZ2~T~QwyWVTnkZXIstg3mBtE8hlDEHBSNjc6919N4xJg1ZWctuWoekBGnYfVv-e927vYCCXPx8wXppXzZZLjN4kBv04eJ0bv4p~XtUgG8tWl9zVVO5fKdeqrSgRGR0X823xc6vEF7EDmrV1pKQWwQnbu1D2WR8Lz6zP7uLu2AQg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Armscye',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/29b0/7002/59470311ff7077e6ba7ae32cff5b95fa?Expires=1699833600&Signature=aTl2CAGPc3rpCNpPoevwTOBuujbF~6VU9kIDqaEYowF7~Tq~e6L7gFVfLqfrsf5wi5pUPHglBfP08b2vRgMl9wpC91IRcZhQZeweyGT9vE-CifUmt~lYNS23mJDMhOxrs1Zj~Nc5x2~-or66~y8lYEWB~lxrC4nRqScPGDces2BL6zy-v36uWPdEkjufXRo5FWsHp0hthfYEWAVfh3XZTfSZhHVSGF5PFRTAtQDHYt2qoIFtksyWFUZyrCoWz5fxyoCa36G-IzQPomfDSrOshczjPh-uGYxbxawp7RX8pKxEqSFsksMvQxT~Dre9I9~RDAnMGkn7Er4ez34cJkNEgg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Overarm',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5e6e/5230/a2407aba399322df5e519d5a3d8d6f3b?Expires=1699833600&Signature=AMw5buNKEROv1R-8m5IYmEQUWu-nOsHAtZxzBn5T-k9fD9BBOifDxwiChMrTQiZoztPZs8v07dT5jRD7FdzKExXYEknvgRA6iTj5cpGDdSwQI9VH2U2xEkB4MgIeg0f-DdkEYmDz0O6vJchMSaKuHYOIWYY84CmEL7Y7yW5~JltcZmkIGFJSKUjLMEqfHENVXVDleeeHsOBH9GLm0KSbrnkKt0wKvEoiTHBMs9TnWUoInHaNvyZvYMWTjq58oDonCggzVinc82RRr6ZG4wVFVjKKcsG7UjOyluEa5Ydr-b4zPsJhpq9HQ-pGAq4Cw4t0PdHdefslFWJldt11w3nx7g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Chest',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/daba/e3c1/b05d480a26f9d5933d4cf80f32b96a0e?Expires=1699833600&Signature=Qfl0Ox4IPpopXwcQnLIhZPX4ZbZSQyqxXA4-ACMu-74HCFEfbfYXY8s-PwgnoCgrlr30JpW7Xjfbm1E~GXU~KOs0GxaWD0RGh7pj3VCkQ~SN41ZolJ2NyzAV2zSEmiUbmBgMYOXLDOCg6YRUJ2A2NYXcA07VChbyrNyILqIGM36X1BNt7y4jJn5RIsEi7yOIkQ9mxBT-KqJuunYxB6-za4oyus3a-STXxDzpKG~amj4etdauTBwKqf4pbcRagW-2KYmuJMxceP0pFdburlMvk7JOOoJ73gI8Yx3srF-chu5U9ooFkfQVitH5jnO42x0n~0-dr7cuMwaFRTTSCFMp-w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Front Jacket ',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/b89c/f416/b5d129da4df96c77104fa4e368d8fe5d?Expires=1699833600&Signature=dkOLzkrwjkKZ0Ie2TFCsOkc0Z~HyDsnFzaiY9jXt3YqNyB9elV4s7Q8IS4m~-aYKEzsFIMpnlKiFLpmSOrou-aSunCJp2JKVa1fzAZ074yhSWgMLJlTw8yaSASsWrh5q8lcK96j6xzeTghzkx3D0aSQhIOXGjfExrazQ-G9EPvNS8xJjMnmfY5HZ09z1ui-M1dWYCkO6XJJ4hBMDC9j5aeLxcLTSGKyBHrT1fBLaW7ImNzSMLEbl1Di1c7Ji3a9RrCiT-rbLBhpntTYrR282AKjPvhGURj4~P572NvjIObyr4eaXlfY7WBMaP6DX4wQ1g21N3tyZtJxwAEy2I3xh8w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  QCMeasurement(
    title: 'Sleeve',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/07e5/f67e/775b6e19e879a0fcc9cd167fb9c31520?Expires=1699833600&Signature=ohpKuBQX45oYz2ZzAaXWdA9JixMKiN40llmSUycGzCoR2gPkypaZUHUXtjjA2tdiLMLx4rP3VD5VlKOEuKj0p79WGFon6oDeja~KKZb2reSiaQB0m~nAPIZhXb4FX3P6jwCwYgGOEAlRctJQyWdWEVP8kdx98NgHXCyUK~ZheqpsAh0STc1r5v~cGBjq1dEt7Pm5xSXg5akjl1qxpqY-U~JxqFDJ9AGRNPfCGTO5PchIQfYjjOkqRTOIiq~cb7nMY3LscBxjpCPEqrBWoroxFJHItWwujF5Y7eoLbBNNnj9cRtOPezmtw39kFrcb~QDOG-Ww55G3gXxjyTPTn8~~aw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
];
