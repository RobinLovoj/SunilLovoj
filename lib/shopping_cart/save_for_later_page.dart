import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class SaveForLaterPage extends StatefulWidget {
  const SaveForLaterPage({super.key});

  @override
  State<SaveForLaterPage> createState() => _SaveForLaterPageState();
}

class _SaveForLaterPageState extends State<SaveForLaterPage> {
  @override
  void initState() {
    super.initState();
    selectedAddress = fabricData[0];
  }

  List<Map<String, String>> fabricData = [
    {
      "image": "https://5.imimg.com/data5/IK/CH/MY-17036926/polyester-interlock-fabric.jpg",
      "fabricName": "Fabric Mania",
      "storeNumber": "D1056434",
      "roll": "5Mtr",
      "price": "₹450"
    },
    {
      "image": "https://5.imimg.com/data5/WD/HB/MY-5707098/crinkle-polyester-fabric-250x250.jpg",
      "fabricName": "Fabric Mania",
      "storeNumber": "B108456434",
      "roll": "8Mtr",
      "price": "₹500"
    },
    {
      "image": "https://5.imimg.com/data5/MG/GV/GX/SELLER-6291971/polyester-fabric-250x250.jpg",
      "fabricName": "Fabric Mania",
      "storeNumber": "F1066434",
      "roll": "9Mtr",
      "price": "₹800"
    },
  ];

  Map<String, String>? selectedAddress;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableSvg(
          imageName: SvgImages.shoppingCartIcon,
          onTap: () {},
        ),
      ),
      body: SafeArea(
        child: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 15.h,
              ),
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 24.h, bottom: 24.h),
                  child: ReusableText(
                    text: 'Save For Later',
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFont.poppins,
                    color: Color(0xff272728),
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              Expanded(
                flex: 9,
                child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(
                          height: 20.h,
                        ),
                    physics: BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: fabricData.length,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(24.w),
                        width: 335.w,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadiusDirectional.circular(
                              32,
                            ),
                            border: Border.all(color: Color(0xffE0E0E0), width: 1),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 4),
                                color: Color.fromARGB(0, 0, 60, 0),
                              )
                            ]),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Radio<Map<String, String>>(
                                value: fabricData[index],
                                groupValue: selectedAddress,
                                onChanged: (Map<String, String>? value) {
                                  setState(() {
                                    selectedAddress = value;
                                  });
                                },
                                activeColor: AppColor.pinkButton,
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        ReusableImage(
                                          reusableImageType: ReusableImageType.Network,
                                          imageUrl: fabricData[index]["image"],
                                          height: 126.h,
                                          width: 104.w,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        SizedBox(
                                          width: 16.w,
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: fabricData[index]["fabricName"],
                                              color: Color(0xFF000000),
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            SizedBox(
                                              height: 8.h,
                                            ),
                                            ReusableText(
                                              text: 'Store Number-${fabricData[index]["storeNumber"]}',
                                              color: Color(0xFF666666),
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: "${fabricData[index]["roll"]} Roll",
                                      color: Color(0xFF000000),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    ReusableText(
                                      text: '${fabricData[index]["price"]}',
                                      color: Color(0xFF000000),
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: ReusableButton(
                  hight: 43.h,
                  width: 231.w,
                  isBoxDecoration: true,
                  onPressed: () async {},
                  text: "Order Now",
                  style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
