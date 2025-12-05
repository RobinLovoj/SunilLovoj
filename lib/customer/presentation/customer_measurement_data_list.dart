// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

List<QuickOrdermeasurementList> quickOrderMeasurementList = [
  QuickOrdermeasurementList(
      image: ReusableSvg(imageName: SvgImages.customImg), title: 'Custom'),
  QuickOrdermeasurementList(
      image: ReusableSvg(imageName: SvgImages.readyMade), title: 'Readymade'),
];

class QuickOrdermeasurementList {
  String? title;
  Widget image;

  QuickOrdermeasurementList({
    this.title,
    required this.image,
  });
}

class CustomerMeasurementListPage extends HookWidget {
  const CustomerMeasurementListPage(
      {required this.productName,
      required this.gender,
      required this.customerId});
  final String productName;
  final String gender;
  final String customerId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Customer/Measurments',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 67,
          right: 67,
          top: 30,
        ),
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 0.7,
                  crossAxisCount: 2,
                  crossAxisSpacing: 55,
                  mainAxisSpacing: 10),
              itemCount: quickOrderMeasurementList.length,
              itemBuilder: (BuildContext context, int gridIndex) {
                return InkWell(
                  onTap: () {
                    if (gridIndex == 0) {
                      GoRouter.maybeOf(context)!.push(
                          "${AppRouteName.customerMeasurementCustompage}/${gender}/${customerId}");
                      print("${gender},${customerId}");
                    }

                    if (gridIndex == 1) {
                      GoRouter.maybeOf(context)!
                          .push(AppRouteName.customerMeasurementReadyMadepage);
                    }
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 99.h,
                        width: 99.w,
                        decoration: BoxDecoration(
                          color: AppColor.whiteText,
                          border: Border.all(
                            width: 1,
                            color: Color(0xffABABAB),
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        child: quickOrderMeasurementList[gridIndex].image,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      ReusableText(
                        text: quickOrderMeasurementList[gridIndex].title,
                        textAlign: TextAlign.center,
                        color: AppColor.black,
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(
              height: 12.h,
            ),
          ],
        ),
      ),
    );
  }
}
