import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';

class MeasurementFabricItem {
  final String imageUrl;
  final String productName;
  final String? fabricMaterial;
  final String? fabricQuantity;
  final String? quanityType;
  final ReusableImageType imageType;
  final String? fabricName;
  final String? id;

  MeasurementFabricItem({
    required this.imageUrl,
    required this.productName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quanityType,
    this.imageType = ReusableImageType.File,
    this.fabricName,
    this.id,
  });
}

List<MeasurementFabricItem> measurementFabricList = [
  MeasurementFabricItem(
    imageUrl:
        "https://s3-alpha-sig.figma.com/img/70a0/d595/79c97fc3ffbfa8dded4e559a4c3a3a9a?Expires=1699833600&Signature=DaJidJAc4JtuZOsQoPAvaNet6Rg3~R7DfIRODROVA3WW8qrCj~UJ7L~fYDg8w9nEbOtQXhMU2Er0~okChkc73D-TOuK7Kl7VAbeSUqZxp34OlB1Q7PxFzCPExZRNjt2n8iN-mRKZylS5Yl6kfESLpkeqS2VuklfQdr-wzyAUC~cTIVwTMsQ9YiWLZ6OZBZSUgdeimpiqrgjJy1aIW6FKF7pAEErSLqxPRaqW7xkcg2IzkgTygrHeCXziXnRilcf5~8H3i~LF7h~2xoFUHvcEfok1GI7OrQJrNAClvwUnUuIfW36oyVvUw0FEEsWjDGwCCXsgyQB4BtnnRPuoxNZBig__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4",
    productName: "Shirt",
    fabricName: "fsvdf",
    fabricMaterial: "fsdfg",
    fabricQuantity: "sadfas",
  ),
  MeasurementFabricItem(
    imageUrl:
        "https://s3-alpha-sig.figma.com/img/70a0/d595/79c97fc3ffbfa8dded4e559a4c3a3a9a?Expires=1699833600&Signature=DaJidJAc4JtuZOsQoPAvaNet6Rg3~R7DfIRODROVA3WW8qrCj~UJ7L~fYDg8w9nEbOtQXhMU2Er0~okChkc73D-TOuK7Kl7VAbeSUqZxp34OlB1Q7PxFzCPExZRNjt2n8iN-mRKZylS5Yl6kfESLpkeqS2VuklfQdr-wzyAUC~cTIVwTMsQ9YiWLZ6OZBZSUgdeimpiqrgjJy1aIW6FKF7pAEErSLqxPRaqW7xkcg2IzkgTygrHeCXziXnRilcf5~8H3i~LF7h~2xoFUHvcEfok1GI7OrQJrNAClvwUnUuIfW36oyVvUw0FEEsWjDGwCCXsgyQB4BtnnRPuoxNZBig__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4",
    fabricName: "fsvdf",
    productName: "pant",
    fabricMaterial: "fsdfg",
    fabricQuantity: "sadfas",
  ),
  MeasurementFabricItem(
    imageUrl:
        "https://s3-alpha-sig.figma.com/img/70a0/d595/79c97fc3ffbfa8dded4e559a4c3a3a9a?Expires=1699833600&Signature=DaJidJAc4JtuZOsQoPAvaNet6Rg3~R7DfIRODROVA3WW8qrCj~UJ7L~fYDg8w9nEbOtQXhMU2Er0~okChkc73D-TOuK7Kl7VAbeSUqZxp34OlB1Q7PxFzCPExZRNjt2n8iN-mRKZylS5Yl6kfESLpkeqS2VuklfQdr-wzyAUC~cTIVwTMsQ9YiWLZ6OZBZSUgdeimpiqrgjJy1aIW6FKF7pAEErSLqxPRaqW7xkcg2IzkgTygrHeCXziXnRilcf5~8H3i~LF7h~2xoFUHvcEfok1GI7OrQJrNAClvwUnUuIfW36oyVvUw0FEEsWjDGwCCXsgyQB4BtnnRPuoxNZBig__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4",
    fabricName: "fsvdf",
    productName: "Kurti",
    fabricMaterial: "fsdfg",
    fabricQuantity: "sadfas",
  )
];
