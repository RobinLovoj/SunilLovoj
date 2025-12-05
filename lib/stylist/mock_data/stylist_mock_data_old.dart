import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

class StylistProductItem {
  final String? task;
  final String? status;
  final String? urgentStatus;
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
  final String? month;
  final String? date;

  StylistProductItem({
    required this.imageUrl,
    this.task,
    this.status,
    this.urgentStatus,
    required this.productName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quanityType,
    this.imageType = ReusableImageType.File,
    this.fabricName,
    this.pId,
    this.deliveryDate,
    this.orderId,
    this.month,
    this.date,
  });
}

List<StylistProductItem> stylistProductList = [
  StylistProductItem(
    orderId: '4325',
    deliveryDate: '26-11-23',
    pId: 'D105/4325/1',
    task: 'Task1',
    status: "In - Person",
    urgentStatus: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    productName: "Shirt",
    fabricName: "Cotton",
    fabricMaterial: "Cotton",
    fabricQuantity: "23",
    month: "Oct",
    date: "11",
  ),
  StylistProductItem(
    orderId: '4326',
    deliveryDate: '26-11-23',
    pId: 'D105/4325/1',
    task: 'Task1',
    status: "In - Person",
    urgentStatus: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    productName: "Pant",
    fabricName: "Cotton",
    fabricMaterial: "Cotton",
    fabricQuantity: "23",
    month: "Oct",
    date: "11",
  ),
  StylistProductItem(
    orderId: '32415',
    deliveryDate: '01-12-23',
    pId: 'D107/4375/3',
    task: 'Task2',
    status: "Online",
    urgentStatus: "Not Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    fabricName: "Rayon",
    productName: "pant",
    fabricMaterial: "Silk",
    fabricQuantity: "12",
    month: "Oct",
    date: "11",
  ),
  StylistProductItem(
    orderId: '32415',
    deliveryDate: '01-12-23',
    pId: 'D107/4375/3',
    task: 'Task2',
    status: "In - Person",
    urgentStatus: "Not Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    fabricName: "Rayon",
    productName: "Kurti",
    fabricMaterial: "Silk",
    fabricQuantity: "12",
    month: "Oct",
    date: "11",
  ),
  StylistProductItem(
    orderId: '4325',
    deliveryDate: '26-11-23',
    pId: 'D105/4325/1',
    task: 'Task1',
    status: "In - Person",
    urgentStatus: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    productName: "Shirt",
    fabricName: "Cotton",
    fabricMaterial: "Cotton",
    fabricQuantity: "23",
    month: "Oct",
    date: "11",
  ),
  StylistProductItem(
    orderId: '32415',
    deliveryDate: '01-12-23',
    pId: 'D107/4375/3',
    task: 'Task2',
    status: "Online",
    urgentStatus: "Deliver",
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png',
    fabricName: "Rayon",
    productName: "Kurti",
    fabricMaterial: "Silk",
    fabricQuantity: "12",
    month: "Oct",
    date: "11",
  ),
];

class StylistMeasurement {
  final String? imageUrl;
  final String? name;
  StylistMeasurement({this.imageUrl, this.name});
}

List<StylistMeasurement> stylistMeasurementList = [
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/71fa/0275/eabe9863e007d686cc32d652afa84c47?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=e19OKEz36XKeW46mR55-mGjlOXmXUgD-ORi2Ts1u5SbZLLx4WRse5oq787XLZB~N4RON~2yD7w94rGB2lr4YBEjFxGxshYIanJUNBx5pXvOamD~A7bzlcsRfbAZFME3f-bVOZC9yRh0ZXfofCWXAS4DYgezDm45GsWfP~IRPAdrdCQF6u0pck3tU3dif94svWcvmttwJjMbzS0utxWUJy651ogRNRmmaRXNgMCA7zl9Tg0~j-m5uSBw6cTYVflyUBXf3hc2cI3pt6a5fbBgr4c9RmIwRRtokV7R5G3JOYfKw27s03yXvxXuvRRXJcXoZ2NGBHI45kTIPlXzxXqO-WA__",
      name: "Neck"),
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/eaea/f4c7/e9dbd85f9a3591a9050dbdef62d17fa7?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=aOz0S6oohQevNA3IgNYGlSMqu9YwFgKjMD6Xa8xrtWoGRtmQRUeTMDB9fORVmByAAK36PxtaLXluxNFCOTpipmDupvEQCHKoHpJ62cJ~3D0hhAswOm~eVnL8XhcLTdIsLm78RjRIiotLVfjcym7jDwHywd3e8kWfel3QxypruTIaf8FrhgT6fj2qxL9IOSqSzhPqwpaH43gLyiaZkQUgQChynvAnSsKhhv6DZrxaCqJSXoKxmBkq~nNTmkV5oxz9g4IRVyUZxCQsZx98GydCS-Zl39RODaZ-WCLAOvlkbmJLoJVwY3pjw4M5om7llGUD-UJUp-6i8cHT1Tu9IeciLQ__",
      name: "Half Sholder"),
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/e09f/fcc3/271b419f71f0ba9b8f4154f83e471214?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=AlQXww~jy1ci-i~mwyMDVPh4P2W1a1szJfKY0Hq2zmQrGPR3XJ9DXQ~bLUuxcSAEUVoMEEraFyfwvED3gF3j55H2viNiAfTjikp6MlM0XO4DOBTKQXLEFfMcW43LpraTMvBGPmYTM4bgOS8VIQcuMZdGHijmA45odnXdVyqrygad4pKZkFsa44jdDMt0S6-f9f0p8mHe9-yMDF4-QQ3u~Iu4bPJsAjfF1C-Vre6VoeIE6~gN331c4~lJ8yYun2iC3J97qfkr6UzLIcpt2nhp0ds2W86nBarw7991XmA5roBe2692m24X~CKa7K72LewaTgf-fXXfTc72~NjHBHIZqQ__",
      name: "Full Shoulder"),
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/29b0/7002/59470311ff7077e6ba7ae32cff5b95fa?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=VIltWtav4PaG7-DfxNH4PIJ6M49FbmxZD2gvhv4aSOywVQjv5cW77qXiLCzTVD8WLG61k5je5GgORnYBCkrB32ydk0qngQwe0FsBFqmiDhY2iobLCbXMzy8sBJftA8uJIpBvCKXxueDxx7sLmrtZIoz7tO~JyichPTlI7SV0PtAWxUixHl0JFh6s5Yoyl0Dve4K8eXt35BrupuuzyVyi5EJWU-prlqw6Pua6riyRTpkSDNikK9Sxf8VkQw8zKYXIxFs4d7FoCkgbZ9tQ2-9nrZBZG~nOK5L~uGIm44fcSV0iQbzEnqFhHxxLVEqJ0cpMihifgR2ewQloT3bpLJwAtg__",
      name: "Armscye"),
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/5e6e/5230/a2407aba399322df5e519d5a3d8d6f3b?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=eMkSoG1n~xh0b4vbYtpzno0s8MrXw~Xke~SyfkVoHmOOL9gH0Lr4QNpLS9zQvTZD6gXVVBuWHUJj-dE6knLE5-NdAylh8aI7ZR~zDc-ISGHFcMISIh3A3ZCNiP-LM0m9~RqJJFDXtDBJXtn70G-Y5FdeI85qzY88do4evG42T4S-usyKUj8O7OEUVa9CzOUhGUNbiIk2r1F9crc18xD7dJB~Le8cJDq9q-fRD1o-WNpUOph6dePiYLZq~x3tALFggBmTBSU4hsGZWA-hByqyWHmVkHC9EjIsmdYnq9H~i7CzR7PvfvvvZIEoHw1XIH38xG3dgu0nsJHnZlkcWooBRA__",
      name: "Overarm"),
  StylistMeasurement(
      imageUrl:
          "https://s3-alpha-sig.figma.com/img/daba/e3c1/b05d480a26f9d5933d4cf80f32b96a0e?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=crdLj1U-IWeXDBPXiy~cDyAPw8lMnIUI~4-DUbP0i1l6hYTfpbvUB3RU1YC34IP2I3-x9DKFrpYpaHhxqse6LFSUBm4ZYJHOSJss4iNFaYkr4ZDRQc9heqUrMo-kiuG74PjNyR27kXBD8CewOIcJLwsltnAtkTq7~sT~XbVaArYt-E51w-bz4OkbbjsJOXlt5u3XWdHVmb2c002Qv9KX89NM~vJtEKf1eK0WoGVWLl5Wop468UPegz1R1ioRu~iPnQZU533n834uEHrrzMs0mvbYM~Q8pTxiUI-aO4ST2jG2TJAidWYTxqtdZBbX~8ycvTLXVJCI19eam69Tg8LtQA__",
      name: "Chest"),
];

class QualityContolExpandedList {
  String title;
  Widget child;
  QualityContolExpandedList({
    required this.title,
    required this.child,
  });
}

List<OnlineCustomer> orderList = [
  OnlineCustomer.fromJson(
    {
      "_id": "663b653aab258216c3133729",
      "createdAt": "2024-05-08T11:42:50.878Z",
      "productData": [
        {
          "product": [
            {
              "name": "Kurti",
              "productNumber": "1",
              "categories": [
                {
                  "name": "Front Neckline",
                  "styles": [
                    {
                      "styleName": "Stylish",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712997132395.webp",
                      "_id": "663b64d8ab258216c3133250"
                    }
                  ],
                  "_id": "663b64d8ab258216c313324f"
                },
                {
                  "name": "Back Neckline",
                  "styles": [
                    {
                      "styleName": "Curve",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712997365643.webp",
                      "_id": "663b64d8ab258216c3133252"
                    }
                  ],
                  "_id": "663b64d8ab258216c3133251"
                },
                {
                  "name": "Length",
                  "styles": [
                    {
                      "styleName": "Long",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712997560450.webp",
                      "_id": "663b64d8ab258216c3133254"
                    }
                  ],
                  "_id": "663b64d8ab258216c3133253"
                },
                {
                  "name": "Sleeves Styles",
                  "styles": [
                    {
                      "styleName": "Cap",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712997731142.webp",
                      "_id": "663b64d8ab258216c3133256"
                    }
                  ],
                  "_id": "663b64d8ab258216c3133255"
                },
                {
                  "name": "Hemline Styles",
                  "styles": [
                    {
                      "styleName": "Straight Hemline",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712997899062.webp",
                      "_id": "663b64d8ab258216c3133258"
                    }
                  ],
                  "_id": "663b64d8ab258216c3133257"
                },
                {
                  "name": "Slit",
                  "styles": [
                    {
                      "styleName": "Without Slit",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712998112818.webp",
                      "_id": "663b64d8ab258216c313325a"
                    }
                  ],
                  "_id": "663b64d8ab258216c3133259"
                }
              ],
              "fabricImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/fabImage/1713874379208.jpg",
              "fabricName": "Printed",
              "fabricMaterial": "cotten",
              "fabricQuantity": 3.2,
              "quantityType": "Mtr",
              "fabDashNumber": "D10723456",
              "perMeterPrice": "700",
              "_id": "663b64d8ab258216c313324e"
            },
            {
              "name": "Bottom Wear",
              "productNumber": "2",
              "categories": [
                {
                  "name": "Bottom-Wear",
                  "styles": [
                    {
                      "styleName": "Basic Pants Bottomwear",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712999144146.webp",
                      "_id": "663b64d8ab258216c313325d"
                    }
                  ],
                  "_id": "663b64d8ab258216c313325c"
                }
              ],
              "fabricImage": "https://d12hs8wunnl6k1.cloudfront.net/Dress/bottomwear/f13.jpg",
              "fabricName": "Texture LVJ001",
              "fabricMaterial": "Cotton",
              "fabricQuantity": 3.2,
              "quantityType": "Mtr",
              "fabDashNumber": "D107545",
              "perMeterPrice": "299",
              "_id": "663b64d8ab258216c313325b"
            },
            {
              "name": "Dupatta",
              "productNumber": "3",
              "categories": [
                {
                  "name": "Dupatta",
                  "styles": [
                    {
                      "styleName": "One Sided Dupatta",
                      "styleType": "",
                      "styleImage": "https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/SuperadminSubproductPhoto/1712999377991.webp",
                      "_id": "663b64d8ab258216c3133260"
                    }
                  ],
                  "_id": "663b64d8ab258216c313325f"
                }
              ],
              "fabricImage": "https://d12hs8wunnl6k1.cloudfront.net/Dress/dupatta/f8.jpg",
              "fabricName": "Texture LVJ001",
              "fabricMaterial": "Cotton",
              "fabricQuantity": 3.2,
              "quantityType": "Mtr",
              "fabDashNumber": "D107545",
              "perMeterPrice": "199",
              "_id": "663b64d8ab258216c313325e"
            }
          ]
        }
      ],
      "measurementData": [
        {
          "products": [
            {
              "productId": "663b64d8ab258216c313324e",
              "name": "Kurti",
              "mesurments": [
                {
                  "mesurmentName": "Chest ",
                  "mesurmentNumber": "32",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704354961611.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f3"
                },
                {
                  "mesurmentName": "Pant Waist",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704355007110.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f4"
                },
                {
                  "mesurmentName": "Waist",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704355067128.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f5"
                },
                {
                  "mesurmentName": "Hips ",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704355163120.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f6"
                },
                {
                  "mesurmentName": "Full Shoulder",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704357573385.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f7"
                },
                {
                  "mesurmentName": "Half Shoulder",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704357695976.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f8"
                },
                {
                  "mesurmentName": "Armhole",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704357815491.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333f9"
                },
                {
                  "mesurmentName": "Full Sleeve",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704358283208.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333fa"
                },
                {
                  "mesurmentName": "Sleeve ",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704358377173.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333fb"
                },
                {
                  "mesurmentName": "Biceps",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704358491531.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333fc"
                },
                {
                  "mesurmentName": "Wrists",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704358627054.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333fd"
                },
                {
                  "mesurmentName": "Kurti Length",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704362309637.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333fe"
                },
                {
                  "mesurmentName": "Back",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1704365318743.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64edab258216c31333ff"
                }
              ],
              "_id": "663b64edab258216c31333f2"
            },
            {
              "productId": "663b64d8ab258216c313325b",
              "name": "Bottom Wear",
              "mesurments": [
                {
                  "mesurmentName": "Waist",
                  "mesurmentNumber": "35",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991007001.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c313353d"
                },
                {
                  "mesurmentName": "Hips",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991034297.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c313353e"
                },
                {
                  "mesurmentName": "Inseam",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991073291.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c313353f"
                },
                {
                  "mesurmentName": "Outseam",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991122783.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133540"
                },
                {
                  "mesurmentName": "Thigh",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991180818.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133541"
                },
                {
                  "mesurmentName": "Knee",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991196804.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133542"
                },
                {
                  "mesurmentName": "Calf",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991229087.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133543"
                },
                {
                  "mesurmentName": "Ankle",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991253236.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133544"
                },
                {
                  "mesurmentName": "Low Waist Rise",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991387354.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133545"
                },
                {
                  "mesurmentName": "Normal Rise",
                  "mesurmentNumber": "",
                  "mesurmentImage": "https://lovoj.s3.amazonaws.com/uploads/superadminMeasurmentphoto/1705991628341.png",
                  "customerOwnMeasurmentImage": "",
                  "size": "",
                  "alt1": "",
                  "alt2": "",
                  "_id": "663b64f1ab258216c3133546"
                }
              ],
              "_id": "663b64f1ab258216c313353c"
            }
          ]
        }
      ],
      "contrastData": [
        {
          "products": [
            {
              "productId": "663b64d8ab258216c313324e",
              "name": "Kurti",
              "productScreenShot": ["https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/userFabricImages/1715168472550.jpg"],
              "categories": [],
              "DefaultButton": true,
              "customButton": "",
              "DefaultButtonContrast": true,
              "AllContrast": false,
              "OnlyCuffsContrast": false,
              "buttonHoles": "",
              "buttonThreads": "",
              "embroideryText": "",
              "embroideryFonts": "",
              "embroideryThreadColor": "",
              "embroideryThreadPosition": "",
              "_id": "663b64d8ab258216c3133287"
            },
            {
              "productId": "663b64d8ab258216c313325b",
              "name": "Bottom Wear",
              "productScreenShot": ["https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/userFabricImages/1715168472550.jpg"],
              "categories": [],
              "DefaultButton": true,
              "customButton": "",
              "DefaultButtonContrast": true,
              "AllContrast": false,
              "OnlyCuffsContrast": false,
              "buttonHoles": "",
              "buttonThreads": "",
              "embroideryText": "",
              "embroideryFonts": "",
              "embroideryThreadColor": "",
              "embroideryThreadPosition": "",
              "_id": "663b64d8ab258216c3133288"
            },
            {
              "productId": "663b64d8ab258216c313325e",
              "name": "Dupatta",
              "productScreenShot": ["https://lovojs3.s3.ap-south-1.amazonaws.com/uploads/userFabricImages/1715168472550.jpg"],
              "categories": [],
              "DefaultButton": true,
              "customButton": "",
              "DefaultButtonContrast": true,
              "AllContrast": false,
              "OnlyCuffsContrast": false,
              "buttonHoles": "",
              "buttonThreads": "",
              "embroideryText": "",
              "embroideryFonts": "",
              "embroideryThreadColor": "",
              "embroideryThreadPosition": "",
              "_id": "663b64d8ab258216c3133289"
            }
          ]
        }
      ],
      "specialInstructionData": [],
      "quickOrderStatus": {
        "storeID": "65757603ff441f05d8196168",
        "orderNumber": "D107/153",
        "status": true,
        "activeStatus": true,
        "aligned": [],
        "reAligned": [],
        "notAssignedProductIds": [
          {"productId": "663b64d8ab258216c313324e", "_id": "663b653aab258216c3133741"},
          {"productId": "663b64d8ab258216c313325b", "_id": "663b653aab258216c3133742"},
          {"productId": "663b64d8ab258216c313325e", "_id": "663b653aab258216c3133743"}
        ],
        "cutterStatus": [],
        "mastertailorStatus": [],
        "stitchingStatus": [],
        "QCStatus": [],
        "deliveryStatus": []
      },
      "billingData": [
        {
          "_id": "663b653aab258216c3133745",
          "storeId": "65757603ff441f05d8196168",
          "customerId": "65cdfb93532a2da921d73f1f",
          "CustomersSection": [
            {
              "customerName": "Mohan SIngh",
              "gender": "Male",
              "email": "mohan@lovoj.com",
              "phoneNumber": "1234567890",
              "dateOfBirth": "",
              "country": "India",
              "GstTreatment": false,
              "Business": "Mahesh",
              "InvoiceNumber": "D107/0001",
              "InvoiceDate": "2024-05-08T00:00:00.000Z",
              "ShippingAddress": "meerut, meerut, Meerut Uttar Pradesh India 250221",
              "BillingAddress": "meerut, meerut, Meerut Uttar Pradesh India 250221",
              "placeOfSupply": "New Delhi",
              "UrgentOrder": false,
              "_id": "663b653aab258216c3133746"
            }
          ],
          "OrderSection": [
            {
              "CustomizedProduct": {"productId": "663b653aab258216c31336f3"}
            },
            {
              "CustomizedProduct": {"measurementId": "663b653aab258216c3133708"}
            },
            {
              "CustomizedProduct": {"constrastId": "663b653aab258216c3133723"}
            }
          ],
          "CoastSection": [
            {
              "PickupFromStore": false,
              "DeliveryAddress": true,
              "DeliveryCoast": 0,
              "Coupon": "",
              "SubTotal": 1,
              "DeliveryCharges": 0,
              "CouponAmount": 0,
              "Cgst": 0,
              "Sgst": 0,
              "TotalAmount": 1,
              "PaymentAdvance": 1,
              "PendingAmount": 0,
              "DeliveryDate": "2024-05-18T00:00:00.000Z",
              "AlternationDate": "2024-05-28T00:00:00.000Z",
              "Invoice": true,
              "Measurements": true,
              "StylesAndFabrics": true,
              "_id": "663b653aab258216c3133747"
            }
          ],
          "createdAt": "2024-05-08T11:42:50.899Z",
          "updatedAt": "2024-05-08T11:42:50.899Z",
          "__v": 0
        }
      ],
      "customerData": [
        {
          "_id": "65cdfb93532a2da921d73f1f",
          "email": "mohan@lovoj.com",
          "type": "app",
          "mobileNumber": "1234567890",
          "name": "Mohan SIngh",
          "role": "user",
          "createdAt": "2024-02-15T11:54:59.918Z",
          "updatedAt": "2024-02-23T10:28:15.816Z",
          "__v": 0,
          "otp": "979279",
          "otpSentAt": "2024-02-23T10:28:15.815Z"
        }
      ]
    },
  )
];
