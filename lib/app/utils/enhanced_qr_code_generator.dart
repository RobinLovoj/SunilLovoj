import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/widgets/enhanced_qr_print_dialog.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class EnhancedQRCodeGenerator {
  static void showEnhancedOrderQRDialog({
    required BuildContext context,
    required String orderNumber,
    required String productId,
    required String customerName,
    String? customerPhone,
    String? customerEmail,
    VoidCallback? onDownloaded,
    VoidCallback? onPrinted,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: HookBuilder(builder: (context) {
            var qrString = useState<String>('');
            return BlocConsumer<QuickOrderBloc, QuickOrderState>(
              listener: (context, state) {
                if (state is QuickOrderQrGeneratedState &&
                    state.mTQrCodeResponseModel.productqr != null &&
                    state.mTQrCodeResponseModel.productqr!.qrcodeUrl!.isNotEmpty == true) {
                  qrString.value = state.mTQrCodeResponseModel.productqr!.qrcodeUrl ?? '';
                }
              },
              builder: (context, state) {
                final maxWidth = MediaQuery.of(context).size.width - 48.w;
                return Container(
                  width: maxWidth < 360.w ? maxWidth : 360.w,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            Icon(Icons.qr_code, color: AppColor.pinkButton, size: 24.sp),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Center(
                                child: ReusableText(
                                  text: 'Order QR Code',
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                            ),
                            ReusableCloseIcon(onTap: () => Navigator.pop(context)),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // QR Code Display
                        Center(
                          child: Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColor.pinkButton, width: 2.w),
                              borderRadius: BorderRadius.circular(15.r),
                              color: Colors.white,
                            ),
                            child: state is QuickOrderLoadingState
                                ? ReusableCircularProgress.circularProgressIndicator()
                                : (qrString.value.isEmpty
                                    ? ReusableText(
                                        text: 'Generating QR...',
                                        fontSize: 14.sp,
                                        color: Colors.grey[600],
                                      )
                                    : ReusableImage(
                                        reusableImageType: ReusableImageType.Memory,
                                        memoryImage: base64Decode(qrString.value),
                                        width: 200.w,
                                        height: 200.w,
                                        boxFit: BoxFit.contain,
                                      )),
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Order Information
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'Order Details',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                              SizedBox(height: 8.h),
                              _buildOrderInfoRow('Order Number:', orderNumber),
                              _buildOrderInfoRow('Product ID:', productId),
                              _buildOrderInfoRow('Customer:', customerName),
                              if (customerPhone != null && customerPhone.isNotEmpty)
                                _buildOrderInfoRow('Phone:', customerPhone),
                              if (customerEmail != null && customerEmail.isNotEmpty)
                                _buildOrderInfoRow('Email:', customerEmail),
                              _buildOrderInfoRow('Date:', DateTime.now().toString().split(' ')[0]),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ReusableButton(
                                width: double.infinity,
                                hight: 40.h,
                                fontSize: 12.sp,
                                borderSideColor: AppColor.pinkButton,
                                buttonBackgroundColor: AppColor.white,
                                prefixIcon: Icon(EvilIcons.share_apple, color: AppColor.pinkButton, size: 18.sp),
                                text: 'Share QR',
                                textColor: AppColor.pinkButton,
                                fontWeight: FontWeight.w500,
                                onPressed: () async {
                                  if (qrString.value.isEmpty) return;
                                  Uint8List bytes = base64.decode(qrString.value);
                                  String dir = (await getTemporaryDirectory()).path;
                                  String fullpath = '$dir/${orderNumber}-${DateTime.now().millisecondsSinceEpoch}.jpeg';
                                  File file = File(fullpath);
                                  await file.writeAsBytes(bytes);
                                  Share.shareXFiles([XFile(file.path)], subject: 'Share QR');
                                },
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: ReusableButton(
                                width: double.infinity,
                                hight: 40.h,
                                fontSize: 12.sp,
                                borderSideColor: AppColor.pinkButton,
                                buttonBackgroundColor: AppColor.white,
                                prefixIcon: Icon(Feather.download, color: AppColor.pinkButton, size: 18.sp),
                                text: 'Download',
                                textColor: AppColor.pinkButton,
                                fontWeight: FontWeight.w500,
                                onPressed: () async {
                                  if (qrString.value.isEmpty) return;
                                  
                                  // Save QR code to gallery
                                  Uint8List bytes = base64.decode(qrString.value);
                                  final hasAccess = await Gal.hasAccess();
                                  Future<void> save() async {
                                    await Gal.putImageBytes(bytes, name: 'order_${orderNumber}_qr');
                                    ReusableSnackbar(message: 'QR saved to gallery', isDefault: false).showSnackMessage();
                                  }
                                  
                                  bool saveSuccess = false;
                                  if (hasAccess) {
                                    await save();
                                    saveSuccess = true;
                                  } else {
                                    try {
                                      await Gal.requestAccess();
                                      await save();
                                      saveSuccess = true;
                                    } catch (_) {
                                      ReusableSnackbar(message: 'Permission denied', isDefault: false, isError: true)
                                          .showSnackMessage();
                                    }
                                  }
                                  
                                  if (saveSuccess) {
                                    try { onDownloaded?.call(); } catch (_) {}
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),

                        // Print Button (Full Width)
                        ReusableButton(
                          width: double.infinity,
                          hight: 44.h,
                          fontSize: 14.sp,
                          borderSideColor: AppColor.pinkButton,
                          buttonBackgroundColor: AppColor.pinkButton,
                          prefixIcon: Icon(Icons.print, color: Colors.white, size: 18.sp),
                          text: 'Print QR Label',
                          textColor: Colors.white,
                          fontWeight: FontWeight.w600,
                          onPressed: () async {
                            if (qrString.value.isEmpty) {
                              ReusableSnackbar(
                                message: 'QR code not ready for printing',
                                isDefault: false,
                                isError: true,
                              ).showSnackMessage();
                              return;
                            }

                            // Close current dialog
                            Navigator.of(context).pop();

                            // Show enhanced print dialog
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => EnhancedQRPrintDialog(
                                orderNumber: orderNumber,
                                productId: productId,
                                customerName: customerName,
                                qrCodeBase64: qrString.value,
                                onPrintSuccess: () {
                                  onPrinted?.call();
                                },
                                onPrintFailed: () {
                                  // Optional: Add any failure callback
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        );
      },
    );
  }

  static Widget _buildOrderInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: ReusableText(
              text: label,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: ReusableText(
              text: value,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
