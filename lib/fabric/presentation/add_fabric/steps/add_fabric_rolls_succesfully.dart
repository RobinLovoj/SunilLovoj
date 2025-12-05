import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class AddFabricRollSuccessPage extends HookWidget {
  const AddFabricRollSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(addFabricForm);

    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 10.h,
            ),
            Container(
              width: 90.w,
              height: 90.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xff009F10),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                FontAwesome.check,
                color: AppColor.white,
                size: 36.sp,
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            ReusableText(
              text: "Succesfully",
              fontSize: 46.sp,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w600,
              color: Color(0xff000000),
            ),
            ReusableText(
              text: "You have added Fabric to your store catlog!",
              fontSize: 24.sp,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
              color: Color(0xff242424),
              maxLines: 2,
              overflow: TextOverflow.clip,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 5.h,
            ),
            Center(
              child: Container(
                height: 200.h,
                width: 200.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                ),
                child: _form.value.qrCode != null && _form.value.qrCode!.isNotEmpty
                    ? ReusableImage(
                        memoryImage: base64Decode(_form.value.qrCode ?? ''),
                        reusableImageType: ReusableImageType.Memory,
                        height: 200.h,
                        width: 200.w,
                        boxFit: BoxFit.cover,
                      )
                    : SizedBox.shrink(),
              ),
            ),
            SizedBox(
              height: _form.value.qrCode != null && _form.value.qrCode!.isNotEmpty ? 15.h : 0,
            ),
            _form.value.qrCode != null && _form.value.qrCode!.isNotEmpty
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableButton(
                        width: 135.w,
                        hight: 40.h,
                        fontSize: 14.sp,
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
                          if (_form.value.qrCode != null && _form.value.qrCode!.isNotEmpty) {
                            Uint8List bytes = base64.decode(_form.value.qrCode ?? '');
                            String dir = (await getTemporaryDirectory()).path;
                            String fullpath = '$dir/${_form.value.fabDashNumber}.png';
                            File file = File(fullpath);
                            await file.writeAsBytes(bytes).then((value) {
                              XFile _file = new XFile(value.path);
                              Share.shareXFiles([_file],
                                  subject: "Share Qr via",
                                  text: "Checkout this Amazing Fabric I found on Lovoj ${_form.value.fabDashNumber}");
                              // if (Platform.isIOS) {
                              //   Share.shareXFiles([_file], subject: "Share Qr via");
                              // } else {
                              //   Share.shareXFiles([_file],
                              //       text: "${_form.value.fabDescription}", subject: "Share Qr via");
                              // }
                            });
                          }
                        },
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableButton(
                        width: 165.w,
                        hight: 40.h,
                        fontSize: 14.sp,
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
                          if (_form.value.qrCode != null && _form.value.qrCode!.isNotEmpty) {
                            Uint8List bytes = base64.decode(_form.value.qrCode ?? '');
                            final hasAccess = await Gal.hasAccess();
                            if (hasAccess) {
                              await Gal.putImageBytes(
                                bytes,
                                name: _form.value.fabName ?? 'fabric_qr',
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
                                  name: _form.value.fabName ?? 'fabric_qr',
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
                          }
                        },
                      )
                    ],
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
