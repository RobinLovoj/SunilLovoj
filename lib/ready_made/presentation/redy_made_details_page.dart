// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/fabric/widget/show_fab_roll_colors.dart';
import 'package:lovoj/fabric/widget/show_fab_roll_item.dart';
import 'package:lovoj/ready_made/bloc/ready_made_bloc.dart';
import 'package:lovoj/ready_made/bloc/ready_made_event.dart';
import 'package:lovoj/ready_made/mock_data/ready_made_mock_data.dart';
import 'package:lovoj/ready_made/mock_data/readymade_callback_class.dart';
import 'package:lovoj/ready_made/mock_data/readymade_dropdowns_list_page.dart';
import 'package:lovoj/ready_made/presentation/ready_made_details_table.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ReadyMadeDetailsPage extends HookWidget {
  final ReadymadeSetupCallBack callBack;
  ReadyMadeDetailsPage({
    required this.callBack,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Readymade Details",
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          width: double.maxFinite,
          margin: EdgeInsets.symmetric(vertical: 15.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ShrinkButton(
                      child: Icon(
                        Feather.trash,
                        color: AppColor.pinkButton,
                        size: tablet.value ? 22.sp : 18.sp,
                      ),
                      onPressed: () {
                        ReusableDailog(
                            context: context,
                            alertActions: [
                              ReusableButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                width: 80.w,
                                hight: 36.h,
                                buttonBackgroundColor: Colors.white,
                                borderSideColor: AppColor.pinkButton,
                                fontSize: 14.sp,
                                textColor: AppColor.black,
                                text: "No",
                              ),
                              HookBuilder(builder: (context) {
                                var _isDeleting = useState<bool>(false);
                                return ReusableButton(
                                  onPressed: () {
                                    _isDeleting.value = true;
                                    _isDeleting.notifyListeners();
                                    BlocProvider.of<ReadyMadeBloc>(context).add(ReadymadeDeleteEvent(
                                      id: callBack.readyMadeDetails.id ?? '',
                                      onDelete: () {
                                        _isDeleting.value = false;
                                        _isDeleting.notifyListeners();
                                        //  remove Accessories from list
                                        callBack.onDelete();
                                        // Close Popup
                                        Navigator.pop(context);
                                        // Change Page
                                        Navigator.pop(context);
                                      },
                                    ));
                                  },
                                  isLoading: _isDeleting.value,
                                  width: 80.w,
                                  loadingColorLeftDot: AppColor.white,
                                  loadingColorRightDot: AppColor.white,
                                  hight: 36.h,
                                  fontSize: 14.sp,
                                  text: "Yes",
                                );
                              }),
                            ],
                            titlePadding: EdgeInsets.all(15),
                            alertTitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: "Delete Readymade Product",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.black,
                                ),
                                InkWell(
                                  child: Icon(
                                    AntDesign.closecircle,
                                    color: AppColor.pinkButton,
                                  ),
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                )
                              ],
                            ),
                            borderRadius: 12.r,
                            barrierDismiss: true,
                            alertContent: ReusableText(
                              text:
                                  "Are you sure you want to delete this readymade product? By Deleting you will loose this readymade product forever",
                              fontSize: 14.sp,
                              maxLines: 6,
                              fontWeight: FontWeight.w400,
                              color: Color.fromARGB(255, 143, 143, 143),
                            )).alert();
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              callBack.readyMadeDetails.readymadeProductImage != null &&
                      callBack.readyMadeDetails.readymadeProductImage!.isNotEmpty
                  ? Container(
                      width: double.maxFinite,
                      height: tablet.value ? 380.h : 350.h,
                      margin: EdgeInsets.symmetric(
                        horizontal: 24.w,
                      ),
                      // padding: EdgeInsets.symmetric( horizontal: 12.w, vertical: 12.h,),
                      decoration: BoxDecoration(
                        border: Border.all(width: 1.w, color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: ReusableImage(
                        reusableImageType: ReusableImageType.Network,
                        imageUrl: callBack.readyMadeDetails.readymadeProductImage![0],
                        boxFit: BoxFit.cover,
                        width: double.maxFinite,
                        borderRadius: BorderRadius.circular(12.r),
                        height: 350.h,
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: callBack.readyMadeDetails.readymadeProductImage!.length > 1 ? 10.h : 0,
              ),
              callBack.readyMadeDetails.readymadeProductImage != null &&
                      callBack.readyMadeDetails.readymadeProductImage!.isNotEmpty &&
                      callBack.readyMadeDetails.readymadeProductImage!.length > 1
                  ? Container(
                      height: 100.h,
                      margin: EdgeInsets.symmetric(horizontal: 24.w),
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return Container(
                            width: 80.w,
                            height: 80.h,
                            decoration: BoxDecoration(
                              border: Border.all(width: 1.w, color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: ReusableImage(
                              reusableImageType: ReusableImageType.Network,
                              imageUrl: callBack.readyMadeDetails.readymadeProductImage![index + 1],
                              boxFit: BoxFit.cover,
                              width: 80.w,
                              borderRadius: BorderRadius.circular(12.r),
                              height: 80.h,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(
                          width: 10.w,
                        ),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        addRepaintBoundaries: true,
                        itemCount: callBack.readyMadeDetails.readymadeProductImage!.length - 1,
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: 24.h,
              ),
              ShowFabRollItem(
                label: "Product Name",
                text: callBack.readyMadeDetails.productName ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Gender",
                text: callBack.readyMadeDetails.gender ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollColors(
                label: "Color",
                colors:
                    callBack.readyMadeDetails.productColor != null && callBack.readyMadeDetails.productColor!.isNotEmpty
                        ? callBack.readyMadeDetails.productColor!.map<Color>((colorName) {
                            final matchingColor = colorList.firstWhere(
                              (e) => e['name'] == colorName,
                              orElse: () => {'color': 0x00000000},
                            );
                            return Color(matchingColor['color']);
                          }).toList()
                        : [Colors.transparent],
                selectedColor: 0,
                onColorChange: (index) {},
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "HSN/SAC Code",
                text: callBack.readyMadeDetails.hsnSacCode ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Product Category",
                text: callBack.readyMadeDetails.productType ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Fabric",
                text: callBack.readyMadeDetails.fabricUse ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Product Price",
                text: callBack.readyMadeDetails.productPrice ?? '',
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Product Discount",
                text: "${callBack.readyMadeDetails.productDiscount ?? ''}%",
              ),
              SizedBox(
                height: 10.h,
              ),
              ShowFabRollItem(
                label: "Product \nDescription",
                isMultiLine: true,
                text: callBack.readyMadeDetails.productDescription ?? '',
              ),
              SizedBox(
                height: 25.h,
              ),
              callBack.readyMadeDetails.qrCodeURL != null && callBack.readyMadeDetails.qrCodeURL!.isNotEmpty
                  ? Column(
                      children: [
                        ReusableImage(
                          reusableImageType: ReusableImageType.Memory,
                          memoryImage: base64Decode(callBack.readyMadeDetails.qrCodeURL ?? ''),
                          width: tablet.value ? 289.w : 200.w,
                          height: tablet.value ? 300.h : 200.h,
                          boxFit: tablet.value ? BoxFit.contain : BoxFit.none,
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableButton(
                                width: tablet.value ? 185.w : 140.w,
                                hight: tablet.value ? 44.h : 40.h,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                borderSideColor: AppColor.pinkButton,
                                buttonBackgroundColor: AppColor.white,
                                prefixIcon: Icon(
                                  EvilIcons.share_apple,
                                  color: AppColor.pinkButton,
                                  size: 22.sp,
                                ),
                                text: " Share QR",
                                textColor: AppColor.pinkButton,
                                fontWeight: FontWeight.w400,
                                onPressed: () async {
                                  Uint8List bytes = base64.decode(callBack.readyMadeDetails.qrCodeURL ?? '');
                                  String dir = (await getTemporaryDirectory()).path;
                                  String fullpath = '$dir/${callBack.readyMadeDetails.productName}.jpeg';
                                  File file = File(fullpath);

                                  await file.writeAsBytes(bytes).then((value) {
                                    XFile _file = new XFile(value.path);
                                    Share.shareXFiles([_file],
                                        subject: "Share Qr via",
                                        text:
                                            "Checkout this Product I found on Lovoj ${callBack.readyMadeDetails.productName}");
                                  });
                                },
                              ),
                              ReusableButton(
                                width: tablet.value ? 185.w : 140.w,
                                hight: tablet.value ? 44.h : 40.h,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                borderSideColor: AppColor.pinkButton,
                                buttonBackgroundColor: AppColor.white,
                                fontWeight: FontWeight.w400,
                                prefixIcon: Icon(
                                  Feather.download,
                                  color: AppColor.pinkButton,
                                  size: 18.sp,
                                ),
                                text: " Download QR",
                                textColor: AppColor.pinkButton,
                                onPressed: () async {
                                  Uint8List bytes = base64.decode(callBack.readyMadeDetails.qrCodeURL ?? '');
                                  final hasAccess = await Gal.hasAccess();
                                  if (hasAccess) {
                                    await Gal.putImageBytes(
                                      bytes,
                                      name: callBack.readyMadeDetails.productName ?? 'fabric_qr',
                                    ).then((res) {
                                      ReusableSnackbar(
                                        message: "QR Saved to gallery",
                                        isDefault: false,
                                      ).showSnackMessage();
                                    }).catchError((e) {
                                      ReusableSnackbar(
                                              message: "Something Went wrong While Saving QR",
                                              isDefault: false,
                                              isError: true)
                                          .showSnackMessage();
                                    });
                                  } else {
                                    await Gal.requestAccess().then((res) async {
                                      await Gal.putImageBytes(
                                        bytes,
                                        name: callBack.readyMadeDetails.productName ?? 'fabric_qr',
                                      ).then((res) {
                                        ReusableSnackbar(
                                          message: "QR Saved to gallery",
                                          isDefault: false,
                                        ).showSnackMessage();
                                      }).catchError((e) {
                                        ReusableSnackbar(
                                                message: "Something Went wrong While Saving QR",
                                                isDefault: false,
                                                isError: true)
                                            .showSnackMessage();
                                      });
                                    }).catchError((e) {
                                      ReusableSnackbar(
                                              message: "Something Went Wrong While Aasking for Permission",
                                              isDefault: false,
                                              isError: true)
                                          .showSnackMessage();
                                    });
                                  }
                                },
                              )
                            ],
                          ),
                        )
                      ],
                    )
                  : SizedBox(
                      height: 25.h,
                    ),
              ReadyMadeDetailsTable(
                tableData: callBack.readyMadeDetails.size != null
                    ? [
                        ShowReadyMadeDetails(size: 'XS', quantity: callBack.readyMadeDetails.size![0].xs.toString()),
                        ShowReadyMadeDetails(size: 'S', quantity: callBack.readyMadeDetails.size![0].s.toString()),
                        ShowReadyMadeDetails(size: 'M', quantity: callBack.readyMadeDetails.size![0].m.toString()),
                        ShowReadyMadeDetails(size: 'L', quantity: callBack.readyMadeDetails.size![0].l.toString()),
                        ShowReadyMadeDetails(size: 'XL', quantity: callBack.readyMadeDetails.size![0].xl.toString()),
                        ShowReadyMadeDetails(size: 'XXL', quantity: callBack.readyMadeDetails.size![0].xxl.toString()),
                        ShowReadyMadeDetails(
                            size: 'XXXL', quantity: callBack.readyMadeDetails.size![0].xxxl.toString()),
                      ]
                    : [],
              ),
            ],
          ),
        ),
      )),
    );
  }
}
