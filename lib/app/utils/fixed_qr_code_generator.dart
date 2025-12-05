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
import 'package:lovoj/app/services/bluetooth_printer_manager.dart';
import 'package:lovoj/app/widgets/bluetooth_device_dialog.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class FixedQRCodeGenerator {
  static void showFixedOrderQRDialog({
    required BuildContext context,
    required String orderNumber,
    required String productId,
    required String customerName,
    required String orderId, // Required for QR generation
    String? customerPhone,
    String? customerEmail,
    String? fabricImage,
    String? productName,
    String? fabricName,
    String? fabricMaterial,
    String? unit,
    String? pId,
    String? quantity,
    String? qrflag,
    DateTime? createdTime,
    DateTime? deliveryDate,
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
            var isGenerating = useState<bool>(false);
            var hasGenerated = useState<bool>(false);
            var downloadAttempts = useState<int>(0);
            
            // Trigger QR generation when dialog opens
            useEffect(() {
              if (!hasGenerated.value) {
                isGenerating.value = true;
                hasGenerated.value = true;
                
                // Trigger QR generation - try to CREATE QR first (fromCutter: true)
                // If QR already exists, it will be fetched; if not, it will be created
                context.read<QuickOrderBloc>().add(
                  QuickOrderProductQrEvent(
                    orderNumber: orderNumber,
                    orderId: orderId,
                    productId: productId,
                    fromCutter: true, // Set to true to CREATE QR if it doesn't exist
                    fabricImage: fabricImage,
                    productName: productName,
                    fabricName: fabricName,
                    fabricMaterial: fabricMaterial,
                    unit: unit,
                    pId: pId,
                    quantity: quantity,
                    qrflag: qrflag,
                    createdTime: createdTime,
                    deliveryDate: deliveryDate,
                  ),
                );
              }
              return null;
            }, []);
            
            // Reset generation state when dialog is reopened
            useEffect(() {
              // Reset state when component mounts
              qrString.value = '';
              isGenerating.value = false;
              hasGenerated.value = false;
              downloadAttempts.value = 0;
              return null;
            }, []);

            
            
            return BlocConsumer<QuickOrderBloc, QuickOrderState>(
              listener: (context, state) {
                if (state is QuickOrderQrGeneratedState &&
                    state.mTQrCodeResponseModel.productqr != null &&
                    state.mTQrCodeResponseModel.productqr!.qrcodeUrl != null &&
                    state.mTQrCodeResponseModel.productqr!.qrcodeUrl!.isNotEmpty) {
                  qrString.value = state.mTQrCodeResponseModel.productqr!.qrcodeUrl ?? '';
                  isGenerating.value = false;
                } else if (state is QuickOrderLoadingState) {
                  isGenerating.value = true;
                } else if (state is QuickOrderState && !(state is QuickOrderLoadingState) && !(state is QuickOrderQrGeneratedState)) {
                  // Error state - QR generation failed
                  isGenerating.value = false;
                  // qrString.value will remain empty, showing error UI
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
                            child: isGenerating.value
                                ? Column(
                                    children: [
                                      ReusableCircularProgress.circularProgressIndicator(),
                                      SizedBox(height: 8.h),
                                      ReusableText(
                                        text: 'Generating QR Code...',
                                        fontSize: 12.sp,
                                        color: Colors.grey[600],
                                      ),
                                    ],
                                  )
                                : (qrString.value.isEmpty
                                    ? Column(
                                        children: [
                                          Icon(Icons.error_outline, color: Colors.red, size: 48.sp),
                                          SizedBox(height: 8.h),
                                          ReusableText(
                                            text: 'Failed to generate QR code',
                                            fontSize: 12.sp,
                                            color: Colors.red,
                                          ),
                                          SizedBox(height: 8.h),
                                          ReusableButton(
                                            width: 120.w,
                                            hight: 32.h,
                                            fontSize: 10.sp,
                                            borderSideColor: AppColor.pinkButton,
                                            buttonBackgroundColor: AppColor.pinkButton,
                                            text: 'Retry',
                                            textColor: Colors.white,
                                            fontWeight: FontWeight.w500,
                                            onPressed: () {
                                              isGenerating.value = true;
                                              hasGenerated.value = false; // Reset to allow retry
                                              context.read<QuickOrderBloc>().add(
                                                QuickOrderProductQrEvent(
                                                  orderNumber: orderNumber,
                                                  orderId: orderId,
                                                  productId: productId,
                                                  fromCutter: true, // Set to true to CREATE QR if it doesn't exist
                                                  fabricImage: fabricImage,
                                                  productName: productName,
                                                  fabricName: fabricName,
                                                  fabricMaterial: fabricMaterial,
                                                  unit: unit,
                                                  pId: pId,
                                                  quantity: quantity,
                                                  qrflag: qrflag,
                                                  createdTime: createdTime,
                                                  deliveryDate: deliveryDate,
                                                ),
                                              );
                                            },
                                          ),
                                        ],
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

                        

                        // Action Buttons - Icon Only
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Share Icon Button
                            Container(
                              height: 46.h,
                              width: 46.h,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: AppColor.pinkButton, width: 1),
                              ),
                              child: IconButton(
                                onPressed: qrString.value.isEmpty ? null : () async {
                                  Uint8List bytes = base64.decode(qrString.value);
                                  String dir = (await getTemporaryDirectory()).path;
                                  String fullpath = '$dir/${orderNumber}-${DateTime.now().millisecondsSinceEpoch}.jpeg';
                                  File file = File(fullpath);
                                  await file.writeAsBytes(bytes);
                                  Share.shareXFiles([XFile(file.path)], subject: 'Share QR');
                                },
                                icon: Icon(
                                  EvilIcons.share_apple,
                                  color: AppColor.pinkButton,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                            // Download Icon Button
                            Container(
                              height: 46.h,
                              width: 46.h,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: AppColor.pinkButton, width: 1),
                              ),
                              child: IconButton(
                                onPressed: qrString.value.isEmpty ? null : () async {
                                  try {
                                    downloadAttempts.value++;
                                    
                                    // Save QR code to gallery
                                    Uint8List bytes = base64.decode(qrString.value);
                                    final hasAccess = await Gal.hasAccess();
                                    
                                    Future<void> save() async {
                                      await Gal.putImageBytes(bytes, name: 'order_${orderNumber}_qr_${DateTime.now().millisecondsSinceEpoch}');
                                      ReusableSnackbar(message: 'QR saved to gallery successfully!', isDefault: false).showSnackMessage();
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
                                      } catch (e) {
                                        ReusableSnackbar(
                                          message: 'Permission denied. Please allow gallery access in settings.', 
                                          isDefault: false, 
                                          isError: true
                                        ).showSnackMessage();
                                      }
                                    }
                                    
                                    if (saveSuccess) {
                                      try { onDownloaded?.call(); } catch (_) {}
                                      downloadAttempts.value = 0; // Reset on success
                                    }
                                  } catch (e) {
                                    ReusableSnackbar(
                                      message: 'Download failed: ${e.toString()}', 
                                      isDefault: false, 
                                      isError: true
                                    ).showSnackMessage();
                                  }
                                },
                                icon: Icon(
                                  Feather.download,
                                  color: AppColor.pinkButton,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                            // Print Icon Button
                            Container(
                              height: 46.h,
                              width: 46.h,
                              decoration: BoxDecoration(
                                color: AppColor.pinkButton,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: AppColor.pinkButton, width: 1),
                              ),
                              child: IconButton(
                                onPressed: qrString.value.isEmpty ? null : () async {
                                  final manager = BluetoothPrinterManager();
                                  final alreadyConnected = await manager.isConnected();
                                  if (alreadyConnected) {
                                    final ok = await manager.printOrderLabelTspl(
                                      orderNumber: orderNumber,
                                      productId: productId,
                                      customerName: customerName,
                                      qrCodeBase64: qrString.value,
                                      pidDisplay: pId ?? productId, // prefer UI PID (pId), fallback to productId
                                    );
                                    if (ok) {
                                      ReusableSnackbar(message: 'Print sent successfully!', isDefault: false).showSnackMessage();
                                      try { onPrinted?.call(); } catch (_) {}
                                    } else {
                                      ReusableSnackbar(message: 'Print failed. Try again.', isDefault: false, isError: true).showSnackMessage();
                                    }
                                    return;
                                  }

                                  // Not connected: close QR dialog and show in-app device picker dialog
                                  if (Navigator.of(context).canPop()) Navigator.of(context).pop();
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (ctx) => BluetoothDeviceDialog(
                                      orderNumber: orderNumber,
                                      productId: productId,
                                      customerName: customerName,
                                      qrCodeBase64: qrString.value,
                                      onPrintSuccess: () { try { onPrinted?.call(); } catch (_) {} },
                                      onPrintFailed: () {},
                                    ),
                                  );
                                },
                                icon: Icon(
                                  Icons.print,
                                  color: Colors.white,
                                  size: 20.sp,
                                ),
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
