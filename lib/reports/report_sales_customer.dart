// ignore_for_file: public_member_api_docs, sort_constructors_first, unnecessary_null_comparison, unused_field

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lovoj/app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/url_launcher/app_urls_sender.dart';

import '../app/aap_widgets/reusable_image/reusable_image.dart';
import '../app/aap_widgets/reusable_image/reusable_svg.dart';

class ReportSalesCustomer extends StatefulWidget {
  final String? selectedDate;
  final Function(String) onDateSelected;
  ReportSalesCustomer({
    this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<ReportSalesCustomer> createState() => _ReportSalesCustomerState();
}

class _ReportSalesCustomerState extends State<ReportSalesCustomer> with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _opacityAnimation;

  final ValueNotifier<String> _role = ValueNotifier<String>('Export As');
  final ValueNotifier<String> _print = ValueNotifier<String>('assets/images/print.png');

  late String selectedFromDateString = "";
  late String selectedToDateString = "";

  @override
  void initState() {
    super.initState();
    selectedFromDateString = widget.selectedDate ?? '';
    selectedToDateString = widget.selectedDate ?? '';

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(_controller!)
      ..addListener(() {
        setState(() {});
      });

    _controller?.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, String type) async {
    DateTime? firstDatePickerDate = DateTime(2000);
    DateTime initialDatePickerDate = DateTime.now();

    if (type == "to" && selectedFromDateString != null) {
      firstDatePickerDate = DateFormat('dd-MM-yyyy').parse(selectedFromDateString);

      if (initialDatePickerDate.isBefore(firstDatePickerDate)) {
        initialDatePickerDate = firstDatePickerDate;
      }
    } else if (widget.selectedDate != null) {
      initialDatePickerDate = DateFormat("yyyy-MM-dd hh:mm:ss").parse(widget.selectedDate!);
    }

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDatePickerDate,
      firstDate: firstDatePickerDate,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String pickedDateString = DateFormat('dd-MM-yyyy').format(pickedDate);
      setState(() {
        if (type == "from") {
          selectedFromDateString = pickedDateString;
          widget.onDateSelected(selectedFromDateString);
        } else {
          selectedToDateString = pickedDateString;
          widget.onDateSelected(selectedToDateString);
        }
      });
    }
  }

  int expandedIndex = -1;

  List<MyOrderModelUI> myOrderData = [
    MyOrderModelUI(
        orderId: 'IN1021127',
        orderStatus: 'Delivered',
        invoice: 'Invoice',
        userEmail: 'bijay@gmail.com',
        oderStatusNo: [6, 5, 4],
        userName: 'Bijay Sahoo',
        userNumber: '9876786545'),
    MyOrderModelUI(
        orderId: 'IN1022128',
        orderStatus: 'Not Delivered',
        invoice: 'Invoice',
        userEmail: 'piyush@gmail.com',
        userName: 'Piyush',
        oderStatusNo: [2, 1, 5],
        userNumber: '8872386545'),
    MyOrderModelUI(
        orderId: 'IN1022129',
        orderStatus: 'In-Progress',
        invoice: 'Invoice',
        userEmail: 'swati@gmail.com',
        userName: 'Swati',
        oderStatusNo: [4, 2, 1],
        userNumber: '8992386539'),
    MyOrderModelUI(
        orderId: 'IN1032330',
        orderStatus: 'Incomplete',
        invoice: 'Invoice',
        userEmail: 'jyoti@gmail.com',
        userName: 'Jyoti',
        oderStatusNo: [1, 2, 4, 3],
        userNumber: '88723286545'),
    MyOrderModelUI(
        orderId: 'IN1022131',
        orderStatus: 'Disputed',
        invoice: 'Invoice',
        userEmail: 'ram@gmail.com',
        userName: 'Ram',
        oderStatusNo: [4, 2, 3, 1],
        userNumber: '8872386545'),
  ];

  int stepLabelString = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Sales by Customer',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
        actions: [
          ReusableSvg(imageName: SvgImages.mainIcon),
          SizedBox(
            width: 10.w,
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(child: ReusableSvg(imageName: SvgImages.menuIcon)),
                    Container(
                      height: 45.h,
                      child: Row(
                        children: [
                          ReusableSvg(imageName: SvgImages.shareIcon),
                          SizedBox(
                            width: 10.w,
                          ),
                          Container(
                            width: 80.w,
                            child: ReusableDropdown(
                              fontSize: 12.sp,
                              boderRadius: 16,
                              border: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.pinkButton, style: BorderStyle.solid)),
                              suffixIcon: const Icon(
                                Icons.arrow_drop_down,
                                size: 30,
                                color: Color(0xffEE03C9),
                              ),
                              prefixIcon: ReusableSvg(
                                imageName: SvgImages.print,
                              ),
                              onChanged: (p0) {
                                _print.value = p0 ?? '';
                              },
                              value: _print.value,
                              items: []
                                  .map((e) => DropdownMenuItem<String>(
                                        value: e,
                                        child: Image.asset(
                                          e,
                                          width: 30.w,
                                          height: 30.h,
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Container(
                            width: 120.w,
                            child: ReusableDropdown(
                              fontSize: 12.sp,
                              boderRadius: 16,
                              border: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.pinkButton, style: BorderStyle.solid)),
                              suffixIcon: const Icon(
                                Icons.arrow_drop_down,
                                size: 30,
                                color: Color(0xffEE03C9),
                              ),
                              hintText: _role.value.toCapitalized(),
                              onChanged: (p0) {
                                _role.value = p0?.toLowerCase() ?? '';
                              },
                              items: <String>[
                                'Export As',
                                'Complete',
                                'Incomplete',
                              ]
                                  .map((e) => DropdownMenuItem<String>(
                                        value: e,
                                        child: ReusableText(
                                          text: e,
                                          fontSize: 12.sp,
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                ReusableSearchBox(
                  searchHint: 'Search Here',
                ),
                SizedBox(
                  height: 10.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          ReusableText(
                            text: "From",
                            fontFamily: AppFont.poppins,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            child: ReusableTextField(
                              onTap: () => _selectDate(context, 'from'),
                              boderRadius: 16,
                              hintText: selectedFromDateString.isEmpty ? "Frome Date" : selectedFromDateString,
                              hintStyle:
                                  TextStyle(color: Color(0xff8C8C8C), fontSize: 12.sp, fontFamily: AppFont.poppins),
                              suffixIcon: SvgPicture.asset(
                                SvgImages.calenderIcon,
                                fit: BoxFit.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: Row(
                        children: [
                          ReusableText(
                            text: "To",
                            fontFamily: AppFont.poppins,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            child: ReusableTextField(
                              onTap: () => _selectDate(context, 'to'),
                              boderRadius: 16,
                              hintText: selectedToDateString.isEmpty ? "Frome Date" : selectedToDateString,
                              // '09/02/2023',
                              hintStyle:
                                  TextStyle(color: Color(0xff8C8C8C), fontSize: 12.sp, fontFamily: AppFont.poppins),
                              suffixIcon: SvgPicture.asset(
                                SvgImages.calenderIcon,
                                fit: BoxFit.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableButton(
                  width: 150.w,
                  hight: 43.h,
                  isBoxDecoration: false,
                  buttonBackgroundColor: AppColor.pinkButton,
                  onPressed: () async {},
                  text: "Run Report",
                  style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 20.h,
                ),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: 4.h);
                  },
                  itemCount: myOrderData.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          expandedIndex = (expandedIndex != index) ? index : -1;
                        });
                      },
                      child: Stack(alignment: Alignment.topLeft, children: [
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Column(
                            children: [
                              Center(
                                child: Container(
                                  height: 140.h,
                                  width: 342.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Color(0xffF6F6F9),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                              top: 10.h,
                                            ),
                                            child: ReusableText(
                                                text: "Order Id: ${myOrderData[index].orderId}",
                                                fontFamily: AppFont.poppins,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87),
                                          ),
                                          SizedBox(
                                            height: 1.h,
                                          ),
                                          SizedBox(
                                            width: 50.w,
                                          ),
                                          Row(
                                            children: [
                                              if (myOrderData[index].orderStatus == 'Not Delivered') ...[
                                                Padding(
                                                  padding: EdgeInsets.only(right: 20.0.w),
                                                  child: SvgPicture.asset(
                                                    SvgImages.deliverycar,
                                                    fit: BoxFit.none,
                                                  ),
                                                ),
                                              ],
                                              Container(
                                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                                height: 24.h,
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(8.r),
                                                    color: myOrderData[index].orderStatus == 'Delivered'
                                                        ? Color(0xff009F10)
                                                        : myOrderData[index].orderStatus == 'Not Delivered'
                                                            ? Color(0xFFFFAB07)
                                                            : myOrderData[index].orderStatus == 'In-Progress'
                                                                ? Color(0xff000000)
                                                                : myOrderData[index].orderStatus == 'Incomplete'
                                                                    ? AppColor.pinkButton
                                                                    : myOrderData[index].orderStatus == 'Disputed'
                                                                        ? Color(0xFFC80404)
                                                                        : Colors.transparent),
                                                child: Center(
                                                  child: ReusableText(
                                                      text: myOrderData[index].orderStatus,
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(left: 20.w, right: 20.h),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              child: ReusableText(
                                                text: myOrderData[index].userName,
                                                fontFamily: AppFont.poppins,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                GoRouter.maybeOf(context)?.push(AppRouteName.salesInvoicePageRouteName);
                                              },
                                              child: Container(
                                                height: 24.h,
                                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(8),
                                                    color: myOrderData[index].invoice == 'Invoice'
                                                        ? Color(0xff000000)
                                                        : Color(0xff000000)),
                                                child: Center(
                                                  child: ReusableText(
                                                      text: myOrderData[index].invoice,
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(horizontal: 15),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              onTap: () {},
                                              child: Icon(
                                                Icons.email,
                                                color: Color(0xffF603D0),
                                                size: 20,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                AppUrlsSender().sendMail(mailTO: myOrderData[index].userEmail ?? '');
                                              },
                                              child: Text(
                                                myOrderData[index].userEmail ?? '',
                                                style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black87),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 25.w,
                                            ),
                                            InkWell(
                                              child: Icon(
                                                Icons.call,
                                                color: Color(0xffF603D0),
                                                size: 20,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () async {
                                                final Uri smsLaunchUri = Uri(
                                                  scheme: 'tel',
                                                  path: '0118 999 881 999 119 7253',
                                                  queryParameters: <String, String>{
                                                    'body':
                                                        Uri.encodeComponent('Example Subject & Symbols are allowed!'),
                                                  },
                                                );
                                                if (await canLaunchUrl(smsLaunchUri)) {
                                                  launchUrl(smsLaunchUri);
                                                }
                                              },
                                              child: Text(
                                                myOrderData[index].userNumber ?? '',
                                                style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black87),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              expandedIndex == index
                                  ? Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(color: Color(0xffE7E7F6))),
                                      padding: EdgeInsets.all(10),
                                      child: Column(
                                        children: [
                                          ListView.separated(
                                              padding: EdgeInsets.zero,
                                              physics: BouncingScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (context, i) => Container(
                                                    padding: EdgeInsets.all(
                                                      10.w,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Color(0xffF603D0).withValues(alpha: 0.20),
                                                      ),
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.end,
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Stack(
                                                              alignment: Alignment.topLeft,
                                                              children: [
                                                                ReusableImage(
                                                                    width: 95.w,
                                                                    height: 100.h,
                                                                    reusableImageType: ReusableImageType.Assets,
                                                                    assetsImageName: "assets/images/shirtImage.png"),
                                                                Positioned(
                                                                  top: 5,
                                                                  right: 5,
                                                                  child: ReusableCloseIcon(),
                                                                )
                                                              ],
                                                            ),
                                                            SizedBox(
                                                              width: 5.w,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets.only(left: 15.w, top: 5.h),
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                children: [
                                                                  Row(
                                                                    children: [
                                                                      ReusableText(
                                                                        text: "Product - Shirt",
                                                                        fontFamily: AppFont.poppins,
                                                                        fontSize: 14.sp,
                                                                        fontWeight: FontWeight.w600,
                                                                        color: AppColor.black,
                                                                      ),
                                                                      SizedBox(
                                                                        width: 20,
                                                                      ),
                                                                      ReusableText(
                                                                          text: "P ID : 28",
                                                                          fontFamily: AppFont.poppins,
                                                                          fontSize: 14.sp,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: AppColor.black),
                                                                    ],
                                                                  ),
                                                                  ReusableText(
                                                                    text: "Order Date- 2023-06-19",
                                                                    fontFamily: AppFont.poppins,
                                                                    fontSize: 14.sp,
                                                                    fontWeight: FontWeight.w500,
                                                                    color: Color(0xff8C8C8C),
                                                                  ),
                                                                  ReusableText(
                                                                    text: "Delivery Date- 2023-06-19",
                                                                    fontFamily: AppFont.poppins,
                                                                    fontSize: 14.sp,
                                                                    fontWeight: FontWeight.w500,
                                                                    color: Color(0xffC80404),
                                                                  ),
                                                                  SizedBox(
                                                                    height: 7,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                              separatorBuilder: (context, index) => SizedBox(
                                                    height: 10.h,
                                                  ),
                                              itemCount: myOrderData[index].oderStatusNo!.length),
                                        ],
                                      ),
                                    )
                                  : SizedBox.shrink(),
                              SizedBox(
                                height: 15,
                              ),
                            ],
                          ),
                        ),
                      ]),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyOrderModelUI {
  String? userName;
  String? orderId;
  String? userEmail;
  String? userNumber;
  String? orderStatus;
  String? invoice;
  List<int>? oderStatusNo;
  MyOrderModelUI(
      {this.userName,
      this.orderId,
      this.userEmail,
      this.userNumber,
      this.orderStatus,
      this.oderStatusNo,
      this.invoice});
}
