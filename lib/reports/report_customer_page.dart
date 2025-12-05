import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/reports/reports_list.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportCustomerPage extends StatefulWidget {
  const ReportCustomerPage({super.key});

  @override
  State<ReportCustomerPage> createState() => _ReportCustomerPageState();
}

class _ReportCustomerPageState extends State<ReportCustomerPage> {
  final ValueNotifier<List<String>> cameraImage = ValueNotifier<List<String>>([
    'No',
    'No',
    'No',
  ]);
  late ValueNotifier<List<bool>> expandedStatesNotifier;
  @override
  void initState() {
    super.initState();
    expandedStatesNotifier = ValueNotifier<List<bool>>(
        List.generate(reportsList.length, (index) => false));
  }

  bool isExpanded = false;
  List<ImageName> imageNameList = [
    ImageName(imageName: 'Front'),
    ImageName(imageName: 'Side'),
    ImageName(imageName: 'Back'),
  ];

  List<CustomerDetails> customerDetailsList = [
    CustomerDetails(
      image: ReusableImage(
        assetsImageName: PngImages.userPicC,
        reusableImageType: ReusableImageType.Assets,
      ),
      userEmail: 'bijay@gmail.com',
      userName: 'Bijay Sahoo',
      location: 'Todermal Road New Delhi',
    ),
    CustomerDetails(
        image: ReusableImage(
          assetsImageName: PngImages.userPicC,
          reusableImageType: ReusableImageType.Assets,
        ),
        userEmail: 'piyush@gmail.com',
        userName: 'Piyush',
        location: 'Noida Sector 63'),
    CustomerDetails(
        image: ReusableImage(
          assetsImageName: PngImages.userPicC,
          reusableImageType: ReusableImageType.Assets,
        ),
        userEmail: 'swati@gmail.com',
        userName: 'Swati',
        location: 'New Delhi West'),
    CustomerDetails(
        image: ReusableImage(
          assetsImageName: PngImages.userPicC,
          reusableImageType: ReusableImageType.Assets,
        ),
        userEmail: 'jyoti@gmail.com',
        userName: 'Jyoti',
        location: 'Todermal Road New Delhi'),
    CustomerDetails(
        image: ReusableImage(
          assetsImageName: PngImages.userPicC,
          reusableImageType: ReusableImageType.Assets,
        ),
        userEmail: 'ram@gmail.com',
        userName: 'Ram',
        location: 'Todermal Road New Delhi'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Reports/Customer',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              ValueListenableBuilder<List<bool>>(
                  valueListenable: expandedStatesNotifier,
                  builder: (context, expandedStates, child) {
                    double listItemHeight = 200.0;
                    double separatorHeight = 20.0;
                    double totalHeight = (reportsList.length * listItemHeight) +
                        ((reportsList.length - 1) * separatorHeight);
                    return Container(
                      height: totalHeight,
                      child: ListView.separated(
                          padding: EdgeInsets.only(top: 20.h),
                          separatorBuilder: (context, index) => SizedBox(
                                height: 20,
                              ),
                          shrinkWrap: true,
                          itemCount: reportsList.length,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Theme(
                              data: Theme.of(context)
                                  .copyWith(dividerColor: Colors.transparent),
                              child: Column(
                                children: [
                                  Card(
                                    elevation: 0,
                                    child: ExpansionTile(
                                      initiallyExpanded: expandedStates[index],
                                      onExpansionChanged: (bool expanded) {
                                        if (expanded) {
                                          for (int i = index + 1;
                                              i < expandedStates.length;
                                              i++) {
                                            expandedStates[i] = true;
                                          }
                                        } else {
                                          for (int i = index + 1;
                                              i < expandedStates.length;
                                              i++) {
                                            expandedStates[i] = false;
                                          }
                                        }
                                        expandedStatesNotifier.value =
                                            List.from(expandedStates);
                                      },
                                      tilePadding: EdgeInsets.all(2),
                                      leading: Padding(
                                          padding: EdgeInsets.only(left: 8.0),
                                          child:
                                              customerDetailsList[index].image),
                                      title: ReusableText(
                                        text: customerDetailsList[index]
                                            .userName
                                            .toString(),
                                        textStyle: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          color: isExpanded
                                              ? AppColor.pinkButton
                                              : AppColor.black,
                                        ),
                                      ),
                                      subtitle: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.email_sharp,
                                                size: 14,
                                                color: AppColor.pinkButton,
                                              ),
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              ReusableText(
                                                text: customerDetailsList[index]
                                                    .userEmail
                                                    .toString(),
                                                textStyle: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: AppFont.poppins,
                                                  color: isExpanded
                                                      ? AppColor.pinkButton
                                                      : AppColor.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_on,
                                                size: 18,
                                                color: AppColor.pinkButton,
                                              ),
                                              SizedBox(
                                                width: 4.w,
                                              ),
                                              ReusableText(
                                                text: customerDetailsList[index]
                                                    .location
                                                    .toString(),
                                                textStyle: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: AppFont.poppins,
                                                  color: isExpanded
                                                      ? AppColor.pinkButton
                                                      : AppColor.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 24.w, vertical: 24.h),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text: 'Phone Number:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: '7896543920',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text:
                                                        'Alternate Phone Number:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: '8886543920',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text: 'Email:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: 'example@gmail.com',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text: 'Date of birth:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: '02/10/23',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text: 'Gender:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: 'Male',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  ReusableText(
                                                    text: 'Address:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  ReusableText(
                                                    text: 'Delhi Ncr',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Color(0xff979797),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ReusableText(
                                                    text: 'Image:',
                                                    textStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: AppColor.black,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: List.generate(
                                                      3,
                                                      (index) => Column(
                                                        children: [
                                                          Container(
                                                            height: 150.h,
                                                            width: 85.w,
                                                            margin:
                                                                EdgeInsets.all(
                                                                    5),
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .all(
                                                                Radius.circular(
                                                                    16),
                                                              ),
                                                              border:
                                                                  Border.all(
                                                                color: Color(
                                                                    0xffE8E6EA),
                                                              ),
                                                            ),
                                                            child: ReusableSvg(
                                                              imageName:
                                                                  SvgImages
                                                                      .camera,
                                                              fit: BoxFit.none,
                                                            ),
                                                          ),
                                                          ReusableText(
                                                            text: imageNameList[
                                                                    index]
                                                                .imageName,
                                                            textStyle:
                                                                TextStyle(
                                                              fontSize: 16.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontFamily:
                                                                  AppFont
                                                                      .poppins,
                                                              color: Color(
                                                                  0xff000000),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 24.w, vertical: 10.h),
                                          child: ReusableButton(
                                            width: 162.w,
                                            hight: 40.h,
                                            isBoxDecoration: false,
                                            buttonBackgroundColor:
                                                AppColor.pinkButton,
                                            onPressed: () async {
                                              GoRouter.maybeOf(context)?.push(
                                                  AppRouteName
                                                      .reportSealesByCustomerPageRouteName);
                                            },
                                            text: "Order Details",
                                            style: TextStyle(
                                              fontFamily: AppFont.poppins,
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                      trailing: SizedBox(
                                        width: 40.w,
                                        child: Icon(
                                          Icons.keyboard_arrow_down_sharp,
                                          color: AppColor.pinkButton,
                                        ),
                                      ),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                          width: 2, color: Color(0xffE8E6EA)),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                    );
                  }),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      )),
    );
  }
}

class CustomerDetails {
  String? userName;
  String? location;
  String? userEmail;
  Widget image;

  CustomerDetails({
    this.userName,
    this.userEmail,
    this.location,
    required this.image,
  });
}

class ImageName {
  String? imageName;

  ImageName({
    this.imageName,
  });
}
