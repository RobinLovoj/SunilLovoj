// ignore_for_file: must_be_immutable, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/widget/order_Status_stepper.dart';
import 'package:lovoj/sales_module/mock_data/sales_mock_data.dart';

class SalesMyOrdercard extends HookWidget {
  SalesMyOrdercard({
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    var _myOrderList = useState<List<MyOrderModelUI>>(salesmyOrderData);

    return HookBuilder(builder: (context) {
      final _animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
      var _deliveryDetails = useState<bool>(false);
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 0.w),
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            ListView.separated(
              separatorBuilder: (context, index) => SizedBox(
                height: 15.h,
              ),
              itemCount: _myOrderList.value[index].productDetails.length,
              padding: EdgeInsets.zero,
              physics: BouncingScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, i) => Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Color.fromARGB(246, 201, 3, 208), width: 0.5.w),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableImage(
                          reusableImageType: ReusableImageType.Network,
                          imageUrl:
                              'https://s3-alpha-sig.figma.com/img/70a0/d595/79c97fc3ffbfa8dded4e559a4c3a3a9a?Expires=1702252800&Signature=WHRIzNQF2Uoo5pup511aKgN5hJyjnqQIPUR4DRee8LmawIYOePMlwr1C0-H1JPZIYr8CcpfF04twqbdq6TLGA9PtpJnijx18ZuJFcm1LaB-UvB4puwEo9BAkXmcy0u7aEaMji6lFV42Kvxi-mKzZSeWEEyyjhy0oOiK2V3tE0EU6k~1EyLBo0TAasgRF~UjGbeFNMRHjffqyR~IKpJFeMZR-EPu3JH~cQet-6oNUlwGnrPFV7zz3Lo3WjwKC~G9nr3NfaYfkEdNN69qcnTPWDHvDQghrJChyy0brg3wg40MXxiG85YhFShsJza~WitNf8Ay~O~gri87D2nVrSSvpOg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
                          height: 99.h,
                          width: 99.w,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 92.w,
                                    decoration: BoxDecoration(
                                        color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    child: ReusableText(
                                      textAlign: TextAlign.center,
                                      text: _myOrderList.value[index].productDetails[i].productName,
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  ReusableText(
                                    textAlign: TextAlign.center,
                                    text: 'P ID: ${_myOrderList.value[index].productDetails[i].pId}',
                                    color: AppColor.black,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: AppFont.poppins,
                                    textDecoration: TextDecoration.underline,
                                    decorationColor: Color(0xff000000),
                                    decorationStyle: TextDecorationStyle.solid,
                                    decorationThickness: 1.5.w,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 9.h,
                              ),
                              ReusableText(
                                text: 'Fabric Name: ${_myOrderList.value[index].productDetails[i].fabricName}',
                                fontSize: 12.sp,
                                maxLines: 2,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                height: 1.h,
                              ),
                              ReusableText(
                                text: 'Fabric Material: ${_myOrderList.value[index].productDetails[i].fabricMaterial}',
                                fontSize: 12.sp,
                                maxLines: 2,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                height: 1.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: "Fabric Quantity:",
                                    maxLines: 1,
                                    fontSize: 12.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  ReusableText(
                                    text:
                                        "${_myOrderList.value[index].productDetails[i].fabricQuantity}/${salesmyOrderData[index].productDetails[i].quanityType}",
                                    maxLines: 1,
                                    fontSize: 12.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "Order Date- ${_myOrderList.value[index].productDetails[i].orderDate}",
                              fontFamily: AppFont.poppins,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff8C8C8C),
                            ),
                            ReusableText(
                              text: "Delivery Date- ${_myOrderList.value[index].productDetails[i].deliveryDate}",
                              fontFamily: AppFont.poppins,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffC80404),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableSeperator(
                      dashWidth: 2.5.w,
                      color: Color(0xffCBCBCB),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    OrderStatusStepper(
                      key: ValueKey('myStepper'),
                      isSmall: true,
                      currentStep: _myOrderList.value[index].productDetails[i].orderStatus,
                      stepList: [
                        OrderStepModel(stepName: 'Order', stepAssignedto: 'Bijay'),
                        OrderStepModel(stepName: 'Cutting', stepAssignedto: 'Tushar'),
                        OrderStepModel(stepName: 'Master', stepAssignedto: 'Swati'),
                        OrderStepModel(stepName: 'Stitching', stepAssignedto: 'Disha'),
                        OrderStepModel(stepName: 'QC', stepAssignedto: 'Mukul'),
                        OrderStepModel(stepName: 'Delivered', stepAssignedto: 'Mohan'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: ReusableButton(
                suffixIcon: AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) => Transform.rotate(
                          angle: _animationController.value * 1.6,
                          child: Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: AppColor.pinkButton,
                            size: 18.sp,
                          ),
                        )),
                onPressed: () {
                  _deliveryDetails.value = !_deliveryDetails.value;
                  if (_deliveryDetails.value) {
                    _animationController.forward();
                  } else {
                    _animationController.reverse();
                  }
                },
                text: "Delivery Details   ",
                fontSize: 16.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w600,
                textColor: Color(0xffF603D0),
                buttonBackgroundColor: Color(0xffF6F6F9),
                borderSideColor: Color(0xffF603D0),
                hight: 52.h,
                borderRadius: 15,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            _deliveryDetails.value
                ?
                // Shopping Address
                Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(13.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColor.pinkButton, width: 0.5.w),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              children: [
                                ReusableText(
                                  text: 'Shipping Address',
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.black,
                                  fontSize: 16.sp,
                                  fontFamily: AppFont.poppins,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ReusableSeperator(
                              dashWidth: 2.5.w,
                              color: Color(0xffCBCBCB),
                            ),
                            SizedBox(
                              height: 12.h,
                            ),
                            ReusableText(
                              text: 'B-39, Vasant Kunj Enclave New Delhi-110070',
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                              fontSize: 14.sp,
                              fontFamily: AppFont.poppins,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      // Billing Details
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColor.pinkButton, width: 0.5.w),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ReusableText(
                                      text: 'Billing details',
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.black,
                                      fontSize: 16.sp,
                                      fontFamily: AppFont.poppins,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Container(
                                      width: 200.w,
                                      child: ReusableSeperator(
                                        dashWidth: 2.5.w,
                                        color: Color(0xffCBCBCB),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 18.h,
                                    ),
                                    ReusableRichText(
                                      richData: [
                                        RichTextModel(
                                          textColor: Colors.black,
                                          text: 'Total Payment : ',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        RichTextModel(
                                            text: '₹9500',
                                            textColor: Colors.black,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w700)
                                      ],
                                    ),
                                    SizedBox(
                                      height: 9.h,
                                    ),
                                    ReusableText(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.sp,
                                      text: 'Payment Advance : ₹2500',
                                      fontFamily: AppFont.poppins,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 9.h,
                                    ),
                                    ReusableRichText(
                                      richData: [
                                        RichTextModel(
                                            textColor: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp,
                                            text: 'Pending Amount: ₹'),
                                        RichTextModel(
                                          text: '7000',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.sp,
                                          textColor: Color(0XFFC80404),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Container(
                                      height: 46.h,
                                      width: 46.w,
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Image.asset(
                                        height: 33.h,
                                        width: 33.w,
                                        PngImages.pdfImg,
                                        alignment: Alignment.center,
                                        fit: BoxFit.fitHeight,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Container(
                                      height: 46.h,
                                      width: 46.w,
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: IconButton(
                                          onPressed: () {},
                                          icon: Icon(
                                            Icons.share_outlined,
                                            color: AppColor.pinkButton,
                                            size: 18.sp,
                                          )),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Container(
                                      height: 46.h,
                                      width: 46.w,
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: IconButton(
                                          onPressed: () {},
                                          icon: Icon(
                                            Icons.mail_outline_outlined,
                                            color: AppColor.pinkButton,
                                            size: 18.sp,
                                          )),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ReusableButton(
                              isBoxDecoration: true,
                              onPressed: () {
                                showBottomSheet(context);
                              },
                              text: 'Collect Amount & Deliver',
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink(),
          ],
        ),
      );
    });
  }

  void _createPaymentLink(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
          height: 360.h,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Create Payment Link",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    iconColor: AppColor.pinkButton,
                    size: 18.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableTextField(
                excludedLabelText: 'Purpose of Payment',
                excludedLabelStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                hintText: "Enter Purpose of Payment",
                maxLine: 3,
                isLabelExcluded: true,
                color: AppColor.pinkButton,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff8C8C8C),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                boderRadius: 12.w,
                border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffE7E7F6),
                    ),
                    borderRadius: BorderRadius.circular(12.w)),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                excludedLabelText: 'Amount',
                excludedLabelStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                hintText: "₹0",
                maxLine: 3,
                isLabelExcluded: true,
                color: AppColor.pinkButton,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff8C8C8C),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                boderRadius: 12.w,
                border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffE7E7F6),
                    ),
                    borderRadius: BorderRadius.circular(12.w)),
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableButton(
                isBoxDecoration: true,
                hight: 52.h,
                onPressed: () {
                  Navigator.pop(context);
                  _copyShare(context);
                },
                text: 'Generate Link',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColor.whiteText,
                borderSideColor: AppColor.pinkButtonShadowColor,
                fontFamily: AppFont.poppins,
              ),
            ],
          ),
        )).simple();
  }

  void _copyShare(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
          height: 280.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Create Payment Link",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    iconColor: AppColor.pinkButton,
                    size: 18.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: "Amount",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: "₹7000",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black.withValues(alpha: 0.50),
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: "Payment Link",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: "https://razorpay.com/payment-links/",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black.withValues(alpha: 0.50),
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: ReusableButton(
                        hight: 43.h,
                        width: 142.w,
                        isBoxDecoration: true,
                        boxShadowColor: AppColor.white,
                        buttonBackgroundColor: AppColor.white,
                        textColor: AppColor.pinkText,
                        onPressed: () async {},
                        prefixIcon: Icon(
                          Icons.copy_outlined,
                          color: AppColor.pinkText,
                          size: 18.sp,
                        ),
                        text: " Copy Link",
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Expanded(
                    flex: 1,
                    child: ReusableButton(
                      hight: 43.h,
                      width: 142.w,
                      isBoxDecoration: true,
                      onPressed: () async {},
                      prefixIcon: Icon(
                        Icons.share_outlined,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                      text: " Share Link",
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        )).simple();
  }

  showBottomSheet(parentContext) {
    showModalBottomSheet(
        context: parentContext,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.w),
          topRight: Radius.circular(16.w),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return HookBuilder(builder: (context) {
            var _myOrderList = useState<List<MyOrderModelUI>>(salesmyOrderData);
            return Container(
              width: double.maxFinite,
              height: 782.h,
              padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Delivery",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 20.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                      ReusableCloseIcon(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        iconColor: AppColor.pinkButton,
                        size: 18.sp,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ReusableText(
                        textAlign: TextAlign.end,
                        text: "Select All",
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 16.sp,
                          color: Color(0xffF603D0),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Expanded(
                    flex: 6,
                    child: ListView.separated(
                      separatorBuilder: (
                        context,
                        index,
                      ) =>
                          SizedBox(
                        height: 15.h,
                      ),
                      itemCount: _myOrderList.value[index].productDetails.length,
                      padding: EdgeInsets.zero,
                      physics: BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, i) => Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: ReusableImage(
                                  reusableImageType: ReusableImageType.Network,
                                  imageUrl:
                                      'https://s3-alpha-sig.figma.com/img/70a0/d595/79c97fc3ffbfa8dded4e559a4c3a3a9a?Expires=1702252800&Signature=WHRIzNQF2Uoo5pup511aKgN5hJyjnqQIPUR4DRee8LmawIYOePMlwr1C0-H1JPZIYr8CcpfF04twqbdq6TLGA9PtpJnijx18ZuJFcm1LaB-UvB4puwEo9BAkXmcy0u7aEaMji6lFV42Kvxi-mKzZSeWEEyyjhy0oOiK2V3tE0EU6k~1EyLBo0TAasgRF~UjGbeFNMRHjffqyR~IKpJFeMZR-EPu3JH~cQet-6oNUlwGnrPFV7zz3Lo3WjwKC~G9nr3NfaYfkEdNN69qcnTPWDHvDQghrJChyy0brg3wg40MXxiG85YhFShsJza~WitNf8Ay~O~gri87D2nVrSSvpOg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
                                  height: 99.h,
                                  width: 99.w,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              Expanded(
                                flex: 6,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 92.w,
                                          decoration: BoxDecoration(
                                              color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                          child: ReusableText(
                                            textAlign: TextAlign.center,
                                            text: _myOrderList.value[index].productDetails[i].productName,
                                            fontSize: 16.sp,
                                            color: Colors.white,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 9.h,
                                    ),
                                    ReusableText(
                                      text: 'Fabric Name: ${_myOrderList.value[index].productDetails[i].fabricName}',
                                      fontSize: 12.sp,
                                      maxLines: 2,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 1.h,
                                    ),
                                    ReusableText(
                                      text:
                                          'Fabric Material: ${_myOrderList.value[index].productDetails[i].fabricMaterial}',
                                      fontSize: 12.sp,
                                      maxLines: 2,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 1.h,
                                    ),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: "Fabric Quantity:",
                                          maxLines: 1,
                                          fontSize: 12.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        ReusableText(
                                          text:
                                              "${_myOrderList.value[index].productDetails[i].fabricQuantity}/${salesmyOrderData[index].productDetails[i].quanityType}",
                                          maxLines: 1,
                                          fontSize: 12.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Checkbox(
                                  value: false,
                                  activeColor: AppColor.pinkButton,
                                  side: BorderSide(
                                      width: 0.5.w,
                                      color: index != 0 ? Colors.grey.withValues(alpha: 0.5) : Colors.black),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.w),
                                      side: BorderSide(width: 0.5.w, color: Colors.black)),
                                  onChanged: (value) {},
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.maxFinite,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableRichText(
                            richData: [
                              RichTextModel(
                                  textColor: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.sp,
                                  text: 'Pending Amount: ₹'),
                              RichTextModel(
                                text: '7000',
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp,
                                textColor: Color(0XFFC80404),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            hintText: "Enter Pending Amount",
                            maxLine: 1,
                            isLabelExcluded: false,
                            color: AppColor.pinkButton,
                            hintStyle: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff8C8C8C),
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            boderRadius: 12.w,
                            border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 1.w,
                                  color: Color(0xffE7E7F6),
                                ),
                                borderRadius: BorderRadius.circular(12.w)),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            child: ReusableButton(
                              isBoxDecoration: true,
                              onPressed: () {},
                              text: 'Submit Amount',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.whiteText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            child: ReusableButton(
                              isBoxDecoration: false,
                              onPressed: () {
                                Navigator.pop(context);
                                _createPaymentLink(parentContext);
                              },
                              text: 'Create Payment Link',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.pinkText,
                              fontFamily: AppFont.poppins,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              buttonBackgroundColor: AppColor.whiteText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          });
        });
  }
}
