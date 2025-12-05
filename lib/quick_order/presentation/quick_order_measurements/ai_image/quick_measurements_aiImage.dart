// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

List<QuickOrdermeasurementList> quickOrderMeasurementList = [
  QuickOrdermeasurementList(image: ReusableSvg(imageName: SvgImages.frontImg, fit: BoxFit.fitHeight), title: 'Front'),
  QuickOrdermeasurementList(image: ReusableSvg(imageName: SvgImages.backImg, fit: BoxFit.fitHeight), title: 'Back'),
  QuickOrdermeasurementList(
      image: ReusableSvg(
        imageName: SvgImages.leftSideImg,
        fit: BoxFit.fitHeight,
      ),
      title: 'Left side'),
  QuickOrdermeasurementList(
      image: ReusableSvg(imageName: SvgImages.rightSideImg, fit: BoxFit.fitHeight), title: 'Right side'),
];

class QuickOrdermeasurementList {
  String? title;
  Widget image;

  QuickOrdermeasurementList({
    this.title,
    required this.image,
  });
}

class QuickMeasurementAiImagePage extends StatelessWidget {
  QuickMeasurementAiImagePage({
    super.key,
  });
  ValueNotifier<List<String>> cameraImage = ValueNotifier<List<String>>([
    'No',
    'No',
    'No',
    'No',
  ]);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick../Meas../ AI img',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ReusableSearchBox(
                      searchHint: "Search Product Name",
                      onSearchTap: (query) {},
                      onSearchQuery: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 80),
                        itemCount: quickOrderMeasurementList.length,
                        itemBuilder: (BuildContext context, int gridIndex) {
                          return Container(
                            height: 230.h,
                            child: InkWell(
                              child: Wrap(
                                runSpacing: 21,
                                alignment: WrapAlignment.center,
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        height: 202.h,
                                        width: 161.w,
                                        decoration: BoxDecoration(
                                          color: Color(0xffEDEDED),
                                          border: Border.all(width: 1.0.w, color: Color(0xffE8E6EA)),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                        ),
                                        child: Center(
                                          child: InkWell(
                                              onTap: () => ReusableImagePicker().imagePicker(context: context),
                                              child: ValueListenableBuilder(
                                                  valueListenable: cameraImage,
                                                  builder: (context, value, child) {
                                                    return InkWell(
                                                        onTap: () {
                                                          ReusableImagePicker()
                                                              .imagePicker(context: context)
                                                              .then((imagePath) =>
                                                                  cameraImage.value[gridIndex] = imagePath!)
                                                              .whenComplete(() {
                                                            cameraImage.notifyListeners();
                                                          });
                                                        },
                                                        child: cameraImage.value[gridIndex] == 'No'
                                                            ? quickOrderMeasurementList[gridIndex].image
                                                            : ReusableImage(
                                                                reusableImageType: ReusableImageType.File,
                                                                imagePath: cameraImage.value[gridIndex],
                                                                boxFit: BoxFit.fitHeight,
                                                              ));
                                                  })),
                                        ),
                                      ),
                                      Positioned(
                                          right: 5,
                                          top: 5,
                                          child: ReusableCloseIcon(
                                            onTap: () {
                                              cameraImage.value[gridIndex] = 'No';
                                              cameraImage.notifyListeners();
                                            },
                                          ))
                                    ],
                                  ),
                                  ReusableText(
                                    text: quickOrderMeasurementList[gridIndex].title,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 161.w,
                    height: 52.h,
                    child: ReusableButton(
                      onPressed: () async {},
                      text: 'Save',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
