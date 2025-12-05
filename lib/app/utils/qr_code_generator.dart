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
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:printing/printing.dart';
// import 'package:pdf/widgets.dart' as pw;
import 'package:lovoj/app/services/bluetooth_printer_manager.dart';
import 'package:lovoj/app/widgets/bluetooth_device_dialog.dart';

class QRCodeGenerator {
  /// Shows a QR code dialog with order information
  static void showOrderQRDialog({
    required BuildContext context,
    required String orderNumber,
    required String productId,
    required String customerName,
    String? customerPhone,
    String? customerEmail,
    VoidCallback? onDownloaded,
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
                                        text: 'Generating QR...'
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
                        _buildOrderInfoRow('Order Number:', orderNumber),
                        _buildOrderInfoRow('Product ID:', productId),
                        _buildOrderInfoRow('Customer:', customerName),
                        if (customerPhone != null && customerPhone.isNotEmpty)
                          _buildOrderInfoRow('Phone:', customerPhone),
                        if (customerEmail != null && customerEmail.isNotEmpty)
                          _buildOrderInfoRow('Email:', customerEmail),
                        _buildOrderInfoRow('Date:', DateTime.now().toString().split(' ')[0]),
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: ReusableButton(
                                width: double.infinity,
                                hight: 36.h,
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
                                hight: 36.h,
                                fontSize: 12.sp,
                                borderSideColor: AppColor.pinkButton,
                                buttonBackgroundColor: AppColor.white,
                                prefixIcon: Icon(Feather.download, color: AppColor.pinkButton, size: 18.sp),
                                text: 'Download',
                                textColor: AppColor.pinkButton,
                                fontWeight: FontWeight.w500,
                                onPressed: () async {
                                  if (qrString.value.isEmpty) return;
                                  
                                  // First save QR code to gallery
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
                                    
                                    // On-demand Bluetooth: ensure connected or open settings to pair once
                                    final manager = BluetoothPrinterManager();
                                    bool isAlreadyConnected = await manager.isConnected();
                                    if (isAlreadyConnected) {
                                      // If already connected, print directly
                                      ReusableSnackbar(
                                        message: 'Printer connected. Printing...',
                                        isDefault: false,
                                      ).showSnackMessage();
                                      
                                      final printSuccess = await manager.printOrderLabelTspl(
                                        orderNumber: orderNumber,
                                        productId: productId,
                                        customerName: customerName,
                                        qrCodeBase64: qrString.value, // Pass QR code image
                                      );
                                      
                                      if (printSuccess) {
                                        ReusableSnackbar(
                                          message: 'Print sent to Bluetooth printer successfully!',
                                          isDefault: false,
                                        ).showSnackMessage();
                                      } else {
                                        ReusableSnackbar(
                                          message: 'Print failed. Try connecting to printer again.',
                                          isDefault: false,
                                          isError: true,
                                        ).showSnackMessage();
                                      }
                                      
                                      // Close current dialog
                                      if (Navigator.of(context).canPop()) Navigator.of(context).pop();
                                    } else {
                                      // Show in-app Bluetooth device picker dialog to connect and print (no OS settings)
                                      if (Navigator.of(context).canPop()) Navigator.of(context).pop();
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (context) => BluetoothDeviceDialog(
                                          orderNumber: orderNumber,
                                          productId: productId,
                                          customerName: customerName,
                                          qrCodeBase64: qrString.value,
                                          onPrintSuccess: () {},
                                          onPrintFailed: () {},
                                        ),
                                      );
                                    }
                                  }
                                },
                              ),
                            ),
                          ],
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
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: ReusableText(
              text: label,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: ReusableText(
              text: value,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
