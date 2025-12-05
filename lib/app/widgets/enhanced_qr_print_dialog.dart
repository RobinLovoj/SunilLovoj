import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/services/bluetooth_printer_manager.dart';
import 'package:lovoj/app/widgets/bluetooth_device_dialog.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';

class EnhancedQRPrintDialog extends StatefulWidget {
  final String orderNumber;
  final String productId;
  final String customerName;
  final String? qrCodeBase64;
  final VoidCallback? onPrintSuccess;
  final VoidCallback? onPrintFailed;

  const EnhancedQRPrintDialog({
    Key? key,
    required this.orderNumber,
    required this.productId,
    required this.customerName,
    this.qrCodeBase64,
    this.onPrintSuccess,
    this.onPrintFailed,
  }) : super(key: key);

  @override
  State<EnhancedQRPrintDialog> createState() => _EnhancedQRPrintDialogState();
}

class _EnhancedQRPrintDialogState extends State<EnhancedQRPrintDialog> {
  final BluetoothPrinterManager _printerManager = BluetoothPrinterManager();
  bool _isPrinting = false;
  bool _isConnected = false;

  @override
  void initState() {
    super.initState();
    _checkConnectionStatus();
  }

  Future<void> _checkConnectionStatus() async {
    final connected = await _printerManager.forceRefreshConnectionStatus();
    if (mounted) {
      setState(() {
        _isConnected = connected;
      });
    }
  }

  Future<void> _printDirectly() async {
    if (widget.qrCodeBase64 == null || widget.qrCodeBase64!.isEmpty) {
      ReusableSnackbar(
        message: 'QR code not available for printing',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      return;
    }

    setState(() {
      _isPrinting = true;
    });

    try {
      // Use the reliable print method that always establishes fresh connection
      final printSuccess = await _printerManager.reliablePrint(
        orderNumber: widget.orderNumber,
        productId: widget.productId,
        customerName: widget.customerName,
        qrCodeBase64: widget.qrCodeBase64,
      );

      if (mounted) {
        if (printSuccess) {
          ReusableSnackbar(
            message: 'Print sent to Bluetooth printer successfully!',
            isDefault: false,
          ).showSnackMessage();
          widget.onPrintSuccess?.call();
          Navigator.of(context).pop();
        } else {
          ReusableSnackbar(
            message: 'Print failed. Please check printer connection.',
            isDefault: false,
            isError: true,
          ).showSnackMessage();
          widget.onPrintFailed?.call();
        }
      }
    } catch (e) {
      if (mounted) {
        ReusableSnackbar(
          message: 'Print error: $e',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        widget.onPrintFailed?.call();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPrinting = false;
        });
      }
    }
  }

  void _showBluetoothDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => BluetoothDeviceDialog(
        orderNumber: widget.orderNumber,
        productId: widget.productId,
        customerName: widget.customerName,
        qrCodeBase64: widget.qrCodeBase64,
        onPrintSuccess: () {
          widget.onPrintSuccess?.call();
          Navigator.of(context).pop(); // Close this dialog too
        },
        onPrintFailed: widget.onPrintFailed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
          maxWidth: 400.w,
        ),
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.print,
                  color: AppColor.pinkButton,
                  size: 28.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ReusableText(
                    text: 'Print QR Label',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFont.poppins,
                    color: Colors.black87,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close, color: Colors.grey[600]),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            // Preview Label (matching the image format)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey[300]!, width: 1),
                borderRadius: BorderRadius.circular(8.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label Preview Header
                  ReusableText(
                    text: 'Label Preview',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                  SizedBox(height: 12.h),
                  
                  // Label Content (matching the image format)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      border: Border.all(color: Colors.grey[200]!),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left side - Text information
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'PID: ${widget.productId}',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                              SizedBox(height: 4.h),
                              ReusableText(
                                text: 'Product: Sample Product',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                              SizedBox(height: 4.h),
                              ReusableText(
                                text: 'Cust: ${widget.customerName}',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                              SizedBox(height: 4.h),
                              ReusableText(
                                text: 'Order: ${widget.orderNumber}',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(width: 12.w),
                        
                        // Right side - QR Code
                        Container(
                          width: 60.w,
                          height: 60.w,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: widget.qrCodeBase64 != null && widget.qrCodeBase64!.isNotEmpty
                              ? ReusableImage(
                                  reusableImageType: ReusableImageType.Memory,
                                  memoryImage: base64Decode(widget.qrCodeBase64!),
                                  width: 60.w,
                                  height: 60.w,
                                  boxFit: BoxFit.contain,
                                )
                              : Container(
                                  color: Colors.grey[200],
                                  child: Icon(
                                    Icons.qr_code,
                                    color: Colors.grey[400],
                                    size: 30.sp,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20.h),

            // Connection Status
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: _isConnected ? Colors.green[50] : Colors.orange[50],
                border: Border.all(
                  color: _isConnected ? Colors.green[200]! : Colors.orange[200]!,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    _isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
                    color: _isConnected ? Colors.green[600] : Colors.orange[600],
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: ReusableText(
                      text: _isConnected 
                          ? 'Printer Connected - Ready to Print'
                          : 'No Printer Connected - Select Device',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: _isConnected ? Colors.green[700] : Colors.orange[700],
                    ),
                  ),
                  if (!_isConnected)
                    TextButton(
                      onPressed: _checkConnectionStatus,
                      child: ReusableText(
                        text: 'Refresh',
                        fontSize: 12.sp,
                        color: Colors.orange[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isPrinting ? null : () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      side: BorderSide(color: Colors.grey[400]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: ReusableText(
                      text: 'Cancel',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _isPrinting 
                        ? null 
                        : (_isConnected ? _printDirectly : _showBluetoothDialog),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.pinkButton,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: _isPrinting
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 16.w,
                                height: 16.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              ReusableText(
                                text: 'Printing...',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _isConnected ? Icons.print : Icons.bluetooth,
                                size: 18.sp,
                                color: Colors.white,
                              ),
                              SizedBox(width: 8.w),
                              ReusableText(
                                text: _isConnected ? 'Print Now' : 'Select Printer',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Help Text
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[600], size: 16.sp),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: ReusableText(
                      text: 'Make sure your thermal printer is turned ON and connected via Bluetooth',
                      fontSize: 11.sp,
                      color: Colors.blue[700],
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
