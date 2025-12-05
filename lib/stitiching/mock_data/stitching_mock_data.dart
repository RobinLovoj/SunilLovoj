import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/stitiching/model/stitching_alteration_response_model.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/widget/stitching_contrast_widget.dart';
import 'package:lovoj/stitiching/widget/stitching_customer_photos.dart';
import 'package:lovoj/stitiching/widget/stitching_measurement_widget.dart';
import 'package:lovoj/stitiching/widget/stitching_speacial_instruction_widget.dart';
import 'package:lovoj/stitiching/widget/stitching_style_prview.dart';

class StitchingProductItem {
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

  StitchingProductItem({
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

List<StitchingProductItem> stitchingProductList = [
  StitchingProductItem(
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
  StitchingProductItem(
    orderId: '32415',
    deliveryDate: '01-12-23',
    pId: 'D102/56325/4',
    task: 'Task2',
    status: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    fabricName: "Rayon",
    productName: "pant",
    fabricMaterial: "Silk",
    fabricQuantity: "12",
  ),
];

class StitchingExpandedList {
  String title;
  final Widget Function(CustomerDatumT? cData, ProductData? pData, Data? mData, Data? sData, ContrastsData? contrast)
      child;
  StitchingExpandedList({
    required this.title,
    required this.child,
  });
}

class StitchingAlterationExpandedList {
  String title;
  final Widget Function(CustomerDatum? cData, AltreationProductData? pData, AltreationMeasurementData? mData,
      AltreationSpecialInstructionData? sData) child;
  StitchingAlterationExpandedList({
    required this.title,
    required this.child,
  });
}

List<StitchingAlterationExpandedList> stitchingAlterationExpandedList = [
  StitchingAlterationExpandedList(
    title: 'Customer Photos',
    child: (cData, pData, mData, sData) =>
        StitchingCustomerPhotos(CustomerDatumT.fromJson(cData?.toJson() ?? {}), Data.fromJson(mData?.toJson() ?? {})),
  ),
  StitchingAlterationExpandedList(
    title: 'Measurements',
    child: (cData, pData, mData, sData) => StitchingMeasurementPage(
      item: Data.fromJson(mData?.toJson() ?? {}),
    ),
  ),
  StitchingAlterationExpandedList(
    title: 'Special Instruction',
    child: (cData, pData, mData, sData) => StitchingSpecialInstruction(
      item: Data.fromJson(sData?.toJson() ?? {}),
    ),
  ),
];

List<StitchingExpandedList> stitchingExpandedList = [
  StitchingExpandedList(
    title: 'Customer Photos',
    child: (cData, pData, mData, sData, contrast) =>
        StitchingCustomerPhotos(cData ?? CustomerDatumT(), mData ?? Data()),
  ),
  StitchingExpandedList(
    title: 'Style Preview',
    child: (cData, pData, mData, sData, contrast) => StitchingStylePreview(
      item: pData ?? ProductData(),
    ),
  ),
  StitchingExpandedList(
    title: 'Measurements',
    child: (cData, pData, mData, sData, contrast) => StitchingMeasurementPage(
      item: mData ?? Data(),
    ),
  ),
  StitchingExpandedList(
    title: 'Contrast',
    child: (cData, pData, mData, sData, contrast) => StitchingContrast(
      item: contrast ?? ContrastsData(),
    ),
  ),
  StitchingExpandedList(
    title: 'Special Instruction',
    child: (cData, pData, mData, sData, contrast) => StitchingSpecialInstruction(
      item: sData ?? Data(),
    ),
  ),
];

class StylePreviewList {
  final String StylePreviewListName;
  final String StylePreviewListType;
  final String StylePreviewListImage;

  StylePreviewList({
    required this.StylePreviewListName,
    required this.StylePreviewListType,
    required this.StylePreviewListImage,
  });
}

final List<StylePreviewList> stylePreviewLists = [
  StylePreviewList(
    StylePreviewListName: "Flap",
    StylePreviewListType: "Classic Flap",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699615022580.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Collar",
    StylePreviewListType: "Classic Collar",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698758528027.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Cuffs",
    StylePreviewListType: "Barrel Cuffs",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698843755486.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Sleeves",
    StylePreviewListType: "Long Sleeves",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699598209940.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Pleat",
    StylePreviewListType: "Box Pleat",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699601212237.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Yoke",
    StylePreviewListType: "Normal Yoke",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699615786720.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Classic",
    StylePreviewListType: "Classic",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699616203458.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Placket",
    StylePreviewListType: "Front Placket",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699612877283.png",
  ),
  StylePreviewList(
    StylePreviewListName: "Fit",
    StylePreviewListType: "Regular Fit",
    StylePreviewListImage: "https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1699616398030.png",
  ),
];

class MTCustomerPhotoList {
  String imageUrl;
  String imageName;
  MTCustomerPhotoList({
    required this.imageUrl,
    required this.imageName,
  });
}

List<MTCustomerPhotoList> masterTailorCustomerPhotoList = [
  MTCustomerPhotoList(
    imageUrl: 'Front',
    imageName:
        'https://s3-alpha-sig.figma.com/img/4a55/833c/aa4013a8e68e6ba2ea337db86f4af1a2?Expires=1701648000&Signature=KIjiykQSFNtgHbh~8i9ptpjnwnvMmDWpZD46moJwQkKTBCF2SHotlkV0Dm6AgZxezqfbiZn3WSl70hCMLV1dCfE8QnQ8g9TyPUgRZNcKAyF-aPE2is6VwaPrKqTyAvL0zg0HizaQEHppCIBzeHNNy4Y3F8ujVAda4E4vaBWq~57w8nikuZmEDKYP5gU~rQRW~qlZPoJfyby3BxrcfqHehcc-W2IU10AKuZcLzMB~ecyQPYs47E8cR-M-nEoHmzoJfIVpiSBwL-gUxbKzjCyTisUfMdOrY8HBLjmnT7tdCsmve~9Ypmu9Lqcq3j-iwg2Chb7hw78NiW0F~cMZuSetsQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  ),
  MTCustomerPhotoList(
    imageUrl: 'Side',
    imageName:
        'https://s3-alpha-sig.figma.com/img/df78/5d34/b1ad96b74740fdac30e7f3d0d93094cc?Expires=1701648000&Signature=ZyXeMTNMGUIot~dejsoagA-CmmqRCvJahMmR-4B6Uw-q52683udgdU0m0SHcLD8-1ce4aeh5QJeHoWFMcVDtuTjOpyr9atTnxQB~X44bwSKCcsNjndiG4feABo-NK-rs4oXD3AY6Xn3RMzOlSE2EIVCe9qFhnFD2JLDQjGZh8PrnZGez7XjVzTy-meWUZiitsgAy9RdKFTcy5BDBLM0f9pbpVhqvzibu12RUIvHCSczkt3BbkxrpcWP6fiWfEp4X5ksMdV-rUHu1OmkkqlXTqyJqX-Z2INm22~lZ4FVbc2z8TzBI2G~i3S-nrq~rZ7j-HP7YNvGqzOHOPSmamuEosA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  ),
  MTCustomerPhotoList(
    imageUrl: 'Back',
    imageName:
        'https://s3-alpha-sig.figma.com/img/4a55/833c/aa4013a8e68e6ba2ea337db86f4af1a2?Expires=1701648000&Signature=KIjiykQSFNtgHbh~8i9ptpjnwnvMmDWpZD46moJwQkKTBCF2SHotlkV0Dm6AgZxezqfbiZn3WSl70hCMLV1dCfE8QnQ8g9TyPUgRZNcKAyF-aPE2is6VwaPrKqTyAvL0zg0HizaQEHppCIBzeHNNy4Y3F8ujVAda4E4vaBWq~57w8nikuZmEDKYP5gU~rQRW~qlZPoJfyby3BxrcfqHehcc-W2IU10AKuZcLzMB~ecyQPYs47E8cR-M-nEoHmzoJfIVpiSBwL-gUxbKzjCyTisUfMdOrY8HBLjmnT7tdCsmve~9Ypmu9Lqcq3j-iwg2Chb7hw78NiW0F~cMZuSetsQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  ),
];

class TailorMesaurment {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  TailorMesaurment({required this.title, required this.imageUrl, this.imageWidth = 80, this.imageHeight = 80});
}

List<TailorMesaurment> MaleStyle = [
  TailorMesaurment(
    title: 'Neck',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/71fa/0275/eabe9863e007d686cc32d652afa84c47?Expires=1699833600&Signature=DvOe5u9EGj23buYrQ3lkUcsi86aNIoRCwAVluFic-KDjUyS4F9eJ7feoCjWNnK4vF6xyCW55hUke7O5Btc2Q4kMoaaBf5cAVHdtUMRuzfiMWM8MLtQDauf1jkqeV4ztlvQzkWcR1hxSOs3BWzAGgvyXQQkwyk8am5yXkMa3gfBLfZ6k~XGZuAHcpTii3Unk3JefepJ82eZ~JLEfwTSjOA2g4mFrqQ0O5QaBWGfhjsy2YIcQF4L38ep0-vnzwcXnSBbLq3i448X~Yox76yLg~TttPVvdHlnbOQnLy3pbTj42nyvlmCCbn8m2rKXg76k9SXe7IBn8oDY5FFr3jnvcL3g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Half Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/eaea/f4c7/e9dbd85f9a3591a9050dbdef62d17fa7?Expires=1699833600&Signature=NV7TT9JE5Ca4Xy0M7Opv8CR21eR1ck-r3CIaKJANrhfaG4YQyMJ1CcqDa6T4b74-pyfiBIdVL4HWjsrBV-1hp9Ise1d6GD1VTxqrHjUqPJ94NWqw5S2CbzDIvfplSw3gyTiVnVXrihdMUTf6sjSNGVtHChIAqb4bgPyIDYBuFpn997JGdsQkEU2GruMB8qY2yNfAo4dMWkdTVg4t1qCODm0KRwllcbuZSyDv19Mudi2JGA~eOHuaAHwgsoZzltYd4MC3BYFHmHo3aIzrpAamtNrmRyEvAwRxVMntKY2rPqWoYTWw0wQvLcx8KnWmg0Aez68hLv63aUYto96Vb2bZSw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Full Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e09f/fcc3/271b419f71f0ba9b8f4154f83e471214?Expires=1699833600&Signature=WC05io7GAfYbdQKL9Famg9t6k-Nf1cfq6VU40an6BDK~vHpJ3zihTxZb0o2Q7iMebBCLUmMmHT-LNqfhh0HgsKen~iaB5dq1tZawp2TEeV8Hol73y3i9QE9cY9gRoJyVqTzENBXYHHqorDyRp7CZKMTrmTv4Vhnzv3NeNy-dycNZ2~T~QwyWVTnkZXIstg3mBtE8hlDEHBSNjc6919N4xJg1ZWctuWoekBGnYfVv-e927vYCCXPx8wXppXzZZLjN4kBv04eJ0bv4p~XtUgG8tWl9zVVO5fKdeqrSgRGR0X823xc6vEF7EDmrV1pKQWwQnbu1D2WR8Lz6zP7uLu2AQg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Armscye',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/29b0/7002/59470311ff7077e6ba7ae32cff5b95fa?Expires=1699833600&Signature=aTl2CAGPc3rpCNpPoevwTOBuujbF~6VU9kIDqaEYowF7~Tq~e6L7gFVfLqfrsf5wi5pUPHglBfP08b2vRgMl9wpC91IRcZhQZeweyGT9vE-CifUmt~lYNS23mJDMhOxrs1Zj~Nc5x2~-or66~y8lYEWB~lxrC4nRqScPGDces2BL6zy-v36uWPdEkjufXRo5FWsHp0hthfYEWAVfh3XZTfSZhHVSGF5PFRTAtQDHYt2qoIFtksyWFUZyrCoWz5fxyoCa36G-IzQPomfDSrOshczjPh-uGYxbxawp7RX8pKxEqSFsksMvQxT~Dre9I9~RDAnMGkn7Er4ez34cJkNEgg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Overarm',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5e6e/5230/a2407aba399322df5e519d5a3d8d6f3b?Expires=1699833600&Signature=AMw5buNKEROv1R-8m5IYmEQUWu-nOsHAtZxzBn5T-k9fD9BBOifDxwiChMrTQiZoztPZs8v07dT5jRD7FdzKExXYEknvgRA6iTj5cpGDdSwQI9VH2U2xEkB4MgIeg0f-DdkEYmDz0O6vJchMSaKuHYOIWYY84CmEL7Y7yW5~JltcZmkIGFJSKUjLMEqfHENVXVDleeeHsOBH9GLm0KSbrnkKt0wKvEoiTHBMs9TnWUoInHaNvyZvYMWTjq58oDonCggzVinc82RRr6ZG4wVFVjKKcsG7UjOyluEa5Ydr-b4zPsJhpq9HQ-pGAq4Cw4t0PdHdefslFWJldt11w3nx7g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Chest',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/daba/e3c1/b05d480a26f9d5933d4cf80f32b96a0e?Expires=1699833600&Signature=Qfl0Ox4IPpopXwcQnLIhZPX4ZbZSQyqxXA4-ACMu-74HCFEfbfYXY8s-PwgnoCgrlr30JpW7Xjfbm1E~GXU~KOs0GxaWD0RGh7pj3VCkQ~SN41ZolJ2NyzAV2zSEmiUbmBgMYOXLDOCg6YRUJ2A2NYXcA07VChbyrNyILqIGM36X1BNt7y4jJn5RIsEi7yOIkQ9mxBT-KqJuunYxB6-za4oyus3a-STXxDzpKG~amj4etdauTBwKqf4pbcRagW-2KYmuJMxceP0pFdburlMvk7JOOoJ73gI8Yx3srF-chu5U9ooFkfQVitH5jnO42x0n~0-dr7cuMwaFRTTSCFMp-w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Front Jacket ',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/b89c/f416/b5d129da4df96c77104fa4e368d8fe5d?Expires=1699833600&Signature=dkOLzkrwjkKZ0Ie2TFCsOkc0Z~HyDsnFzaiY9jXt3YqNyB9elV4s7Q8IS4m~-aYKEzsFIMpnlKiFLpmSOrou-aSunCJp2JKVa1fzAZ074yhSWgMLJlTw8yaSASsWrh5q8lcK96j6xzeTghzkx3D0aSQhIOXGjfExrazQ-G9EPvNS8xJjMnmfY5HZ09z1ui-M1dWYCkO6XJJ4hBMDC9j5aeLxcLTSGKyBHrT1fBLaW7ImNzSMLEbl1Di1c7Ji3a9RrCiT-rbLBhpntTYrR282AKjPvhGURj4~P572NvjIObyr4eaXlfY7WBMaP6DX4wQ1g21N3tyZtJxwAEy2I3xh8w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  TailorMesaurment(
    title: 'Sleeve',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/07e5/f67e/775b6e19e879a0fcc9cd167fb9c31520?Expires=1699833600&Signature=ohpKuBQX45oYz2ZzAaXWdA9JixMKiN40llmSUycGzCoR2gPkypaZUHUXtjjA2tdiLMLx4rP3VD5VlKOEuKj0p79WGFon6oDeja~KKZb2reSiaQB0m~nAPIZhXb4FX3P6jwCwYgGOEAlRctJQyWdWEVP8kdx98NgHXCyUK~ZheqpsAh0STc1r5v~cGBjq1dEt7Pm5xSXg5akjl1qxpqY-U~JxqFDJ9AGRNPfCGTO5PchIQfYjjOkqRTOIiq~cb7nMY3LscBxjpCPEqrBWoroxFJHItWwujF5Y7eoLbBNNnj9cRtOPezmtw39kFrcb~QDOG-Ww55G3gXxjyTPTn8~~aw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
];

class CutPatternsList {
  String title;
  String imageUrl;
  CutPatternsList({
    required this.title,
    required this.imageUrl,
  });
}

List<CutPatternsList> cutPatternsList = [
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/3ffb/2cc8/b995e42ae11fb797b7cd421447e79d69?Expires=1702857600&Signature=lwHpQ85G6xqF~cX58DFhxlgxgh4PxCHfS7g8LTDVy8iPlXMe4VAiOoyvlxloixI7uMCK2bnKbkuG1~DWGCIXzd0pmZ5pBNKNqIQkNQGFFub12NSjEI2GTjKIRySP~xefLRUeLRJlIwZfybv5NkVpLcDZ-p2-twrwt4i51sug-sQ37dpMXG6wAZZTV7fnrYWf9J52sFycAmQ05cJ84W0gVZxczHDlB3DndRbQgeYG6V68o3ZwwZDxNjwJCwGy8cDFK3qfTuSLNH0jc-dkzOCJQ-6potYIrodZUsMIF-JpBXglTgusl1LGV3n9kCRJ5C~EfeungPYWdwa-dtixFtjQHw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Back Yoke'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/4914/4e0a/acf1d9d480fd47422d8d935cc47e5dab?Expires=1702857600&Signature=ITF2DXUQqCeKEv7GX7FdizlsFQIKxulyIozwFflGbaGrByiirX6R~IrMWzebYlPTDqUc29HGfxB1KRc15YOK5HrSrUgLi-3c6Gzaat0XtqEAQoUHEtno5ObgddlEA1nVLnSr~jmKaBPRP5odtht-fx~99HBm-Tpusv4yMOIqvcYbXEowfgI--wX0OQaKZc3P2I4~TlxT-b1GoC4L5vqZINa9cu4uqCPJ1CUta5OqbPm2AjxmNkXzGH~d7RDWmH-ylr152elsdz64s7A-2GbIuDoCWngOQn-KginuEWIJuQWG6jy6y9gQImLZdeJDDiznb-tgCzppX83c-FoH6GOdrw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Back'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/16df/0d80/4da2b333c76ab5cc878ef973f26cc2eb?Expires=1702857600&Signature=jAzg8pA6chGBJ8h~QfhCrDYzIDB~CgD7CMjnViVDeVbNElARxXCszuUtBf6va3yc0jJESpVd2pVP8uGobp7ZMJC5~fGgMIK2RnVZK-iKQyGn0BY~XSNwM69FqLeWjbTiWPoYQwsf49gCZht4D74PmzFgj~AonsqytzcU7MSrANDTV68um59B4dxSJYwEeUy~P5G60icDWwf1RdOp5bhBPP52sLQrOUXeiaBEQC~5Ej7lvLPNOrX7ykN-SwOt3f5wzGF6KIfd2-6ew~Fff58LbGhU9g1xm2cWblx-O162iN1vtw3pE2i6HfwCNXpbJluS2GCQ8KJK3KFilMjpxO04tQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Collar Band'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/fb14/ee3b/99ff43e70dc83c0dedf806ff425476cf?Expires=1702857600&Signature=B0X68CbsFSapYS72whVraNoQk8Pwf79WW-rMkk48zgguvj27cwt~9lyVFlkmZ5dLYiOxSSakuKyFQkbXNkiGOO8aGQ3ukCerdFvtXG7XqHuKgiL85vemBO-o1gpU9haVV-wNRkfCT3M-LdefWWBy2qHfsUDlyu7TT47wP-PgN1pxbOmV4O5hzoqWuuycX5o7f7J8VIqcZe9TaGkfk9m~7XF4vrHYY4mCwu3pXoQAm2Tvuk3Usep7LUzjq~se7g-3LKf86wRryaQdm7EeIjdQaTLbP7crs5anWMmqAdl82RxJuSgyHYH9b-bcTnylaQpt-JioD-NYNzWdgHcY2DDV4A__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Pocket Flap'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/5b59/11f5/cdeea0ea8c137741fb11f51ac476150d?Expires=1702857600&Signature=SSxZkoK4GIgrqG1WKGMjuURq-1Det-o1t3lz6NLLy-jKRTpaMOwNy4XOfcYhMIjRQoahHO6DUuo7bqzjGmaWtDRVF7q0osx9SQ3ASN8KfuxzucmrcU9cyIKm2OwdjHG4iztJW5hzF0llIg5lS7MrfKY2UDv4dAx8b8TRXGibTYjXC4LFg3jpbLVEUGPaD6RHdjoPcesV-mp-3FeqoLXbwulL3wU6SqnW2C0OUDXijCFpzaxD8Kk~CyJkvO5IYYiG3qE~18Y3FziGi3pJ44ypRbXNFoCH1IEJSdWgC9PRcL3QBNX3QADb43Jbmd86XhCeFrEh9-nyQMYofP0g2Se6HQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Front'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/dd62/5c17/916bc41503cada712b8d87b1ab3d29ed?Expires=1702857600&Signature=nNnm0vVh~aWqPtT5-AN6nHRfZigYEyybcmuTp-ATr1id0pus1hbj5E9zIzTOGVrXJLKc6UYRQ~D7cTSS5VZ2ZOi38fq0Ik0MntMcKwDwVE4CVirsQ0ujNxGqf4vHmbZ89-qmx5~uuNAzRpMtCORHvALdwjk~vVoebYeOsOpiuZrpDAHsfbDiw8OLU1E69IMVSV9k8dj2e8CrFIPINeCe2NExyLW-2tDiY7De5s~4qW--iRzB3zeSYxBFcaAsXdufaDTK~zVQ1p-dBuEaE8x~mzF5g2u1MwZRPs8bEb336urmmugvmYYdqtk~xUwJ-riTvDTfzocNGi1wT6GVBd~6cg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Plackets'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/7d9b/a410/c8cd0d226ffa610574d6f42db8cb8410?Expires=1702857600&Signature=F-uj0e5PLJ1NRxi2dfQgUc~JI7L4l2WsNSp51mUFw~zC5yQ0k-dl4uLjabH-NqlgvSLX5mHCcEKUL4MaQmZAgO2tGsloB3lY-EXZzJuCtuzFJa9JcmwCLW5zKytPLxIgzDnxnTVUCiIUKm9Xjm27MddHI5OpSy9lkJiCd1zRYmy~dFETKp2YqXmzpjeL0oo5fUusfez~zhUADd9oz0quNqM5LahzKVy~D8kbGOMGfEmDnc7ayJiKfSUxrr~rLXGe6J6s3gHShA~86wiiX-7Rde0SVJfBL3e4EDpjv5VEBhQugOQtZudMlDm67m3c2G6GZNREXOxqrc0p7sdmlMTZGg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Cuff'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/169c/cd2c/6d67ab56a9286f455e196da1fa4aa14c?Expires=1702857600&Signature=Q~DznJJ~EQdzvvRRnuxWsW3vuSdEW4wWnfZ1AsQpqZwcOt-nzt5Vdm3LD2mKCradOOoK5YFNUXxPcEc-ji6uYmEW~iW0LIJOEO-1eX9jwI7EJlBYRzcoEnbPgSEjp2n-RwawvGq04TdDDT8G8Gq0Te896CiB4vVsi1m9S6lPzrVZOS2cAr6RC0RnWEOi5qQ~V8~qDaSVZU2RfvV24yHqzhJVCKR6f97wol-NG7v61hMwbDGXSYUfh4i4fCJPFUJx5PL-2Ttz1MMwS25al8XWs3LcR3WvxKNk2lPpGGSd3vmtZOd2KVpPo4CLMfN-4NKf0~hmLnEef-yjv4fEwzJuRA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Sleeve'),
  CutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/a991/0df4/a1be1b4843815aed1449b683c2633f33?Expires=1702857600&Signature=LldPSTxLNmNR4vdOAyTq~MW0mnM6ap9OENzv7vO7VRIsRo1jkBba1ed~RMakwszY7j7SFOqpBrFL4IlT7bIZwELaiTd5BdyE-y2H5M7jYDNLmvx62Zy-vG91UzRrCExc4ty5nes3IBKeB0SmfytDJ3H94J~bn6R0bycbbJbW2h4EOgnefN56b35Cv8SUVuQ4CKRZva-eA-wuIX~KsxF~YS0twD6SOwVaY5vR~hMa8gL24u6p4S5Y4BMZpAaRcynZYCzQJlcHTlvnU4eU7Ldo-yiQhz2E9yq-JPIYob5LMo-uGjXJB9Dr6yZ22f8amP6Z0Q2dl~gyNLqFfOghZRe73A__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Sleeve Slit'),
];

class ShowCutPatternsList {
  String title;
  String imageUrl;
  ShowCutPatternsList({
    required this.title,
    required this.imageUrl,
  });
}

List<ShowCutPatternsList> showCutPatternsList = [
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/3ffb/2cc8/b995e42ae11fb797b7cd421447e79d69?Expires=1702857600&Signature=lwHpQ85G6xqF~cX58DFhxlgxgh4PxCHfS7g8LTDVy8iPlXMe4VAiOoyvlxloixI7uMCK2bnKbkuG1~DWGCIXzd0pmZ5pBNKNqIQkNQGFFub12NSjEI2GTjKIRySP~xefLRUeLRJlIwZfybv5NkVpLcDZ-p2-twrwt4i51sug-sQ37dpMXG6wAZZTV7fnrYWf9J52sFycAmQ05cJ84W0gVZxczHDlB3DndRbQgeYG6V68o3ZwwZDxNjwJCwGy8cDFK3qfTuSLNH0jc-dkzOCJQ-6potYIrodZUsMIF-JpBXglTgusl1LGV3n9kCRJ5C~EfeungPYWdwa-dtixFtjQHw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Back Yoke'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/4914/4e0a/acf1d9d480fd47422d8d935cc47e5dab?Expires=1702857600&Signature=ITF2DXUQqCeKEv7GX7FdizlsFQIKxulyIozwFflGbaGrByiirX6R~IrMWzebYlPTDqUc29HGfxB1KRc15YOK5HrSrUgLi-3c6Gzaat0XtqEAQoUHEtno5ObgddlEA1nVLnSr~jmKaBPRP5odtht-fx~99HBm-Tpusv4yMOIqvcYbXEowfgI--wX0OQaKZc3P2I4~TlxT-b1GoC4L5vqZINa9cu4uqCPJ1CUta5OqbPm2AjxmNkXzGH~d7RDWmH-ylr152elsdz64s7A-2GbIuDoCWngOQn-KginuEWIJuQWG6jy6y9gQImLZdeJDDiznb-tgCzppX83c-FoH6GOdrw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Back'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/16df/0d80/4da2b333c76ab5cc878ef973f26cc2eb?Expires=1702857600&Signature=jAzg8pA6chGBJ8h~QfhCrDYzIDB~CgD7CMjnViVDeVbNElARxXCszuUtBf6va3yc0jJESpVd2pVP8uGobp7ZMJC5~fGgMIK2RnVZK-iKQyGn0BY~XSNwM69FqLeWjbTiWPoYQwsf49gCZht4D74PmzFgj~AonsqytzcU7MSrANDTV68um59B4dxSJYwEeUy~P5G60icDWwf1RdOp5bhBPP52sLQrOUXeiaBEQC~5Ej7lvLPNOrX7ykN-SwOt3f5wzGF6KIfd2-6ew~Fff58LbGhU9g1xm2cWblx-O162iN1vtw3pE2i6HfwCNXpbJluS2GCQ8KJK3KFilMjpxO04tQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Collar Band'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/fb14/ee3b/99ff43e70dc83c0dedf806ff425476cf?Expires=1702857600&Signature=B0X68CbsFSapYS72whVraNoQk8Pwf79WW-rMkk48zgguvj27cwt~9lyVFlkmZ5dLYiOxSSakuKyFQkbXNkiGOO8aGQ3ukCerdFvtXG7XqHuKgiL85vemBO-o1gpU9haVV-wNRkfCT3M-LdefWWBy2qHfsUDlyu7TT47wP-PgN1pxbOmV4O5hzoqWuuycX5o7f7J8VIqcZe9TaGkfk9m~7XF4vrHYY4mCwu3pXoQAm2Tvuk3Usep7LUzjq~se7g-3LKf86wRryaQdm7EeIjdQaTLbP7crs5anWMmqAdl82RxJuSgyHYH9b-bcTnylaQpt-JioD-NYNzWdgHcY2DDV4A__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Pocket Flap'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/5b59/11f5/cdeea0ea8c137741fb11f51ac476150d?Expires=1702857600&Signature=SSxZkoK4GIgrqG1WKGMjuURq-1Det-o1t3lz6NLLy-jKRTpaMOwNy4XOfcYhMIjRQoahHO6DUuo7bqzjGmaWtDRVF7q0osx9SQ3ASN8KfuxzucmrcU9cyIKm2OwdjHG4iztJW5hzF0llIg5lS7MrfKY2UDv4dAx8b8TRXGibTYjXC4LFg3jpbLVEUGPaD6RHdjoPcesV-mp-3FeqoLXbwulL3wU6SqnW2C0OUDXijCFpzaxD8Kk~CyJkvO5IYYiG3qE~18Y3FziGi3pJ44ypRbXNFoCH1IEJSdWgC9PRcL3QBNX3QADb43Jbmd86XhCeFrEh9-nyQMYofP0g2Se6HQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Front'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/dd62/5c17/916bc41503cada712b8d87b1ab3d29ed?Expires=1702857600&Signature=nNnm0vVh~aWqPtT5-AN6nHRfZigYEyybcmuTp-ATr1id0pus1hbj5E9zIzTOGVrXJLKc6UYRQ~D7cTSS5VZ2ZOi38fq0Ik0MntMcKwDwVE4CVirsQ0ujNxGqf4vHmbZ89-qmx5~uuNAzRpMtCORHvALdwjk~vVoebYeOsOpiuZrpDAHsfbDiw8OLU1E69IMVSV9k8dj2e8CrFIPINeCe2NExyLW-2tDiY7De5s~4qW--iRzB3zeSYxBFcaAsXdufaDTK~zVQ1p-dBuEaE8x~mzF5g2u1MwZRPs8bEb336urmmugvmYYdqtk~xUwJ-riTvDTfzocNGi1wT6GVBd~6cg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Plackets'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/7d9b/a410/c8cd0d226ffa610574d6f42db8cb8410?Expires=1702857600&Signature=F-uj0e5PLJ1NRxi2dfQgUc~JI7L4l2WsNSp51mUFw~zC5yQ0k-dl4uLjabH-NqlgvSLX5mHCcEKUL4MaQmZAgO2tGsloB3lY-EXZzJuCtuzFJa9JcmwCLW5zKytPLxIgzDnxnTVUCiIUKm9Xjm27MddHI5OpSy9lkJiCd1zRYmy~dFETKp2YqXmzpjeL0oo5fUusfez~zhUADd9oz0quNqM5LahzKVy~D8kbGOMGfEmDnc7ayJiKfSUxrr~rLXGe6J6s3gHShA~86wiiX-7Rde0SVJfBL3e4EDpjv5VEBhQugOQtZudMlDm67m3c2G6GZNREXOxqrc0p7sdmlMTZGg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Cuff'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/169c/cd2c/6d67ab56a9286f455e196da1fa4aa14c?Expires=1702857600&Signature=Q~DznJJ~EQdzvvRRnuxWsW3vuSdEW4wWnfZ1AsQpqZwcOt-nzt5Vdm3LD2mKCradOOoK5YFNUXxPcEc-ji6uYmEW~iW0LIJOEO-1eX9jwI7EJlBYRzcoEnbPgSEjp2n-RwawvGq04TdDDT8G8Gq0Te896CiB4vVsi1m9S6lPzrVZOS2cAr6RC0RnWEOi5qQ~V8~qDaSVZU2RfvV24yHqzhJVCKR6f97wol-NG7v61hMwbDGXSYUfh4i4fCJPFUJx5PL-2Ttz1MMwS25al8XWs3LcR3WvxKNk2lPpGGSd3vmtZOd2KVpPo4CLMfN-4NKf0~hmLnEef-yjv4fEwzJuRA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Sleeve'),
  ShowCutPatternsList(
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/a991/0df4/a1be1b4843815aed1449b683c2633f33?Expires=1702857600&Signature=LldPSTxLNmNR4vdOAyTq~MW0mnM6ap9OENzv7vO7VRIsRo1jkBba1ed~RMakwszY7j7SFOqpBrFL4IlT7bIZwELaiTd5BdyE-y2H5M7jYDNLmvx62Zy-vG91UzRrCExc4ty5nes3IBKeB0SmfytDJ3H94J~bn6R0bycbbJbW2h4EOgnefN56b35Cv8SUVuQ4CKRZva-eA-wuIX~KsxF~YS0twD6SOwVaY5vR~hMa8gL24u6p4S5Y4BMZpAaRcynZYCzQJlcHTlvnU4eU7Ldo-yiQhz2E9yq-JPIYob5LMo-uGjXJB9Dr6yZ22f8amP6Z0Q2dl~gyNLqFfOghZRe73A__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
      title: 'Sleeve Slit'),
];
