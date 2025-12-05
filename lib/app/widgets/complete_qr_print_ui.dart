import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/services/bluetooth_printer_manager.dart';
import 'package:lovoj/app/widgets/bluetooth_device_dialog.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class CompleteQRPrintUI extends StatefulWidget {
  final String orderNumber;
  final String productId;
  final String customerName;
  final String orderId; // Required for QR generation
  final String? customerPhone;
  final String? customerEmail;
  final String? fabricImage;
  final String? productName;
  final String? fabricName;
  final String? fabricMaterial;
  final String? unit;
  final String? pId;
  final String? quantity;
  final String? qrflag;
  final DateTime? createdTime;
  final DateTime? deliveryDate;
  final VoidCallback? onDownloaded;
  final VoidCallback? onPrinted;
  final bool showInfoPanels;
  final bool showAppBar;

  const CompleteQRPrintUI({
    Key? key,
    required this.orderNumber,
    required this.productId,
    required this.customerName,
    required this.orderId,
    this.customerPhone,
    this.customerEmail,
    this.fabricImage,
    this.productName,
    this.fabricName,
    this.fabricMaterial,
    this.unit,
    this.pId,
    this.quantity,
    this.qrflag,
    this.createdTime,
    this.deliveryDate,
    this.onDownloaded,
    this.onPrinted,
    this.showInfoPanels = false,
    this.showAppBar = true,
  }) : super(key: key);

  @override
  State<CompleteQRPrintUI> createState() => _CompleteQRPrintUIState();
}

class _CompleteQRPrintUIState extends State<CompleteQRPrintUI> {
  final BluetoothPrinterManager _printerManager = BluetoothPrinterManager();
  bool _isPrinting = false;
  bool _isConnected = false;
  bool _isGenerating = false;
  String _qrString = '';
  int _downloadAttempts = 0;
  int _printAttempts = 0;

  @override
  void initState() {
    super.initState();
    _checkConnectionStatus();
    _generateQRCode();
  }

  Future<void> _checkConnectionStatus() async {
    final connected = await _printerManager.forceRefreshConnectionStatus();
    if (mounted) {
      setState(() {
        _isConnected = connected;
      });
    }
  }

  Future<void> _generateQRCode() async {
    if (_qrString.isNotEmpty) return; // Already generated

    setState(() {
      _isGenerating = true;
    });

    try {
      // Trigger QR generation
      context.read<QuickOrderBloc>().add(
        QuickOrderProductQrEvent(
          orderNumber: widget.orderNumber,
          orderId: widget.orderId,
          productId: widget.productId,
          fabricImage: widget.fabricImage,
          productName: widget.productName,
          fabricName: widget.fabricName,
          fabricMaterial: widget.fabricMaterial,
          unit: widget.unit,
          pId: widget.pId,
          quantity: widget.quantity,
          qrflag: widget.qrflag,
          createdTime: widget.createdTime,
          deliveryDate: widget.deliveryDate,
        ),
      );
    } catch (e) {
      setState(() {
        _isGenerating = false;
      });
      ReusableSnackbar(
        message: 'Failed to generate QR code: $e',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
    }
  }

  Future<void> _downloadQR() async {
    if (_qrString.isEmpty) {
      ReusableSnackbar(
        message: 'QR code not ready for download',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      return;
    }

    try {
      _downloadAttempts++;
      
      // Save QR code to gallery
      Uint8List bytes = base64.decode(_qrString);
      final hasAccess = await Gal.hasAccess();
      
      Future<void> save() async {
        await Gal.putImageBytes(bytes, name: 'order_${widget.orderNumber}_qr_${DateTime.now().millisecondsSinceEpoch}');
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
        widget.onDownloaded?.call();
        _downloadAttempts = 0; // Reset on success
        
        // IMPORTANT: Don't reset QR string - keep it for printing
        // _qrString remains available for printing after download
      }
    } catch (e) {
      ReusableSnackbar(
        message: 'Download failed: ${e.toString()}', 
        isDefault: false, 
        isError: true
      ).showSnackMessage();
    }
  }

  Future<void> _shareQR() async {
    if (_qrString.isEmpty) {
      ReusableSnackbar(
        message: 'QR code not ready for sharing',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      return;
    }

    try {
      Uint8List bytes = base64.decode(_qrString);
      String dir = (await getTemporaryDirectory()).path;
      String fullpath = '$dir/${widget.orderNumber}-${DateTime.now().millisecondsSinceEpoch}.jpeg';
      File file = File(fullpath);
      await file.writeAsBytes(bytes);
      Share.shareXFiles([XFile(file.path)], subject: 'Share QR Code');
    } catch (e) {
      ReusableSnackbar(
        message: 'Share failed: ${e.toString()}',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
    }
  }

  Future<void> _printQR() async {
    if (_qrString.isEmpty) {
      ReusableSnackbar(
        message: 'QR code not ready for printing',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      return;
    }

    setState(() {
      _isPrinting = true;
      _printAttempts++;
    });

    try {
      // Force refresh connection status before printing
      await _printerManager.forceRefreshConnectionStatus();
      
      final printSuccess = await _printerManager.printOrderLabelTspl(
        orderNumber: widget.orderNumber,
        productId: widget.productId,
        customerName: widget.customerName,
        qrCodeBase64: _qrString,
        forceReconnect: true, // Force reconnection for reliable printing
      );

      if (mounted) {
        if (printSuccess) {
          ReusableSnackbar(
            message: 'Print sent to Bluetooth printer successfully!',
            isDefault: false,
          ).showSnackMessage();
          widget.onPrinted?.call();
          _printAttempts = 0; // Reset on success
        } else {
          ReusableSnackbar(
            message: 'Print failed. Please check printer connection.',
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }
      }
    } catch (e) {
      if (mounted) {
        ReusableSnackbar(
          message: 'Print error: $e',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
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
        qrCodeBase64: _qrString,
        onPrintSuccess: () {
          widget.onPrinted?.call();
        },
        onPrintFailed: () {
          // Optional: Add any failure callback
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<QuickOrderBloc, QuickOrderState>(
      listener: (context, state) {
        if (state is QuickOrderQrGeneratedState &&
            state.mTQrCodeResponseModel.productqr != null &&
            state.mTQrCodeResponseModel.productqr!.qrcodeUrl!.isNotEmpty) {
          setState(() {
            _qrString = state.mTQrCodeResponseModel.productqr!.qrcodeUrl ?? '';
            _isGenerating = false;
          });
        } else if (state is QuickOrderLoadingState) {
          setState(() {
            _isGenerating = true;
          });
        } else if (state is QuickOrderState && !_isGenerating) {
          setState(() {
            _isGenerating = false;
          });
        }
      },
      child: Scaffold(
        appBar: widget.showAppBar
            ? AppBar(
                title: ReusableText(
                  text: 'QR Code & Print',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.poppins,
                  color: Colors.white,
                ),
                backgroundColor: AppColor.pinkButton,
                foregroundColor: Colors.white,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              )
            : null,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!widget.showAppBar) ...[
                  // Minimal header to match modal design: left icon, centered title, right close
                  Row(
                    children: [
                      Icon(Icons.qr_code_2, color: AppColor.pinkButton, size: 18.sp),
                      Expanded(
                        child: Center(
                          child: ReusableText(
                            text: 'Order QR Code',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        child: Icon(Icons.close, color: AppColor.pinkButton, size: 18.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                ],
                // Header Section
                if (widget.showInfoPanels)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColor.pinkButton, AppColor.pinkButton.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.qr_code, color: Colors.white, size: 28.sp),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ReusableText(
                              text: 'Order QR Code',
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppFont.poppins,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      ReusableText(
                        text: 'Generate, download, and print QR codes for your orders',
                        fontSize: 14.sp,
                        color: Colors.white.withOpacity(0.9),
                        fontFamily: AppFont.poppins,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),

                // QR Code Display Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      if (widget.showInfoPanels) ...[
                        ReusableText(
                          text: 'QR Code',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(height: 16.h),
                      ],
                      
                      // QR Code Container
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.pinkButton, width: 2.w),
                          borderRadius: BorderRadius.circular(12.r),
                          color: Colors.white,
                        ),
                        child: _isGenerating
                            ? Column(
                                children: [
                                  ReusableCircularProgress.circularProgressIndicator(),
                                  SizedBox(height: 12.h),
                                  ReusableText(
                                    text: 'Generating QR Code...',
                                    fontSize: 14.sp,
                                    color: Colors.grey[600],
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              )
                            : _qrString.isEmpty
                                ? Column(
                                    children: [
                                      Icon(Icons.error_outline, color: Colors.red, size: 48.sp),
                                      SizedBox(height: 12.h),
                                      ReusableText(
                                        text: 'Failed to generate QR code',
                                        fontSize: 14.sp,
                                        color: Colors.red,
                                        fontFamily: AppFont.poppins,
                                      ),
                                      SizedBox(height: 12.h),
                                      ReusableButton(
                                        width: 120.w,
                                        hight: 36.h,
                                        fontSize: 12.sp,
                                        borderSideColor: AppColor.pinkButton,
                                        buttonBackgroundColor: AppColor.pinkButton,
                                        text: 'Retry',
                                        textColor: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        onPressed: _generateQRCode,
                                      ),
                                    ],
                                  )
                                : ReusableImage(
                                    reusableImageType: ReusableImageType.Memory,
                                    memoryImage: base64Decode(_qrString),
                                    width: 200.w,
                                    height: 200.w,
                                    boxFit: BoxFit.contain,
                                  ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),

                // Order Information Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: 'Order Details',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(height: 12.h),
                      _buildOrderInfoRow('Order Number:', widget.orderNumber),
                      _buildOrderInfoRow('Product ID:', widget.productId),
                      _buildOrderInfoRow('Customer:', widget.customerName),
                      if (widget.customerPhone != null && widget.customerPhone!.isNotEmpty)
                        _buildOrderInfoRow('Phone:', widget.customerPhone!),
                      if (widget.customerEmail != null && widget.customerEmail!.isNotEmpty)
                        _buildOrderInfoRow('Email:', widget.customerEmail!),
                      _buildOrderInfoRow('Date:', DateTime.now().toString().split(' ')[0]),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),

                // Connection Status Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: _isConnected ? Colors.green[50] : Colors.orange[50],
                    border: Border.all(
                      color: _isConnected ? Colors.green[200]! : Colors.orange[200]!,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            _isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
                            color: _isConnected ? Colors.green[600] : Colors.orange[600],
                            size: 24.sp,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: _isConnected 
                                      ? 'Printer Connected'
                                      : 'No Printer Connected',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: _isConnected ? Colors.green[700] : Colors.orange[700],
                                  fontFamily: AppFont.poppins,
                                ),
                                SizedBox(height: 4.h),
                                ReusableText(
                                  text: _isConnected 
                                      ? 'Ready to print'
                                      : 'Select a Bluetooth printer to print',
                                  fontSize: 12.sp,
                                  color: _isConnected ? Colors.green[600] : Colors.orange[600],
                                  fontFamily: AppFont.poppins,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: _checkConnectionStatus,
                            icon: Icon(
                              Icons.refresh,
                              color: _isConnected ? Colors.green[600] : Colors.orange[600],
                              size: 20.sp,
                            ),
                            tooltip: 'Refresh Connection',
                          ),
                        ],
                      ),
                      if (!_isConnected) ...[
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: ReusableButton(
                                width: double.infinity,
                                hight: 36.h,
                                fontSize: 12.sp,
                                borderSideColor: Colors.orange,
                                buttonBackgroundColor: Colors.orange,
                                text: 'Connect Printer',
                                textColor: Colors.white,
                                fontWeight: FontWeight.w500,
                                onPressed: _showBluetoothDialog,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: ReusableButton(
                                width: double.infinity,
                                hight: 36.h,
                                fontSize: 12.sp,
                                borderSideColor: Colors.grey,
                                buttonBackgroundColor: Colors.grey[100],
                                text: 'Settings',
                                textColor: Colors.grey[700],
                                fontWeight: FontWeight.w500,
                                onPressed: () async {
                                  await _printerManager.openBluetoothSettings();
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 24.h),

                // Action Buttons Section
                Column(
                  children: [
                    // Share and Download Row
                    Row(
                      children: [
                        Expanded(
                          child: ReusableButton(
                            width: double.infinity,
                            hight: 44.h,
                            fontSize: 14.sp,
                            borderSideColor: AppColor.pinkButton,
                            buttonBackgroundColor: AppColor.white,
                            prefixIcon: Icon(EvilIcons.share_apple, color: AppColor.pinkButton, size: 18.sp),
                            text: 'Share QR',
                            textColor: AppColor.pinkButton,
                            fontWeight: FontWeight.w500,
                            onPressed: _qrString.isEmpty ? null : _shareQR,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: ReusableButton(
                            width: double.infinity,
                            hight: 44.h,
                            fontSize: 14.sp,
                            borderSideColor: AppColor.pinkButton,
                            buttonBackgroundColor: AppColor.white,
                            prefixIcon: Icon(Feather.download, color: AppColor.pinkButton, size: 18.sp),
                            text: 'Download',
                            textColor: AppColor.pinkButton,
                            fontWeight: FontWeight.w500,
                            onPressed: _qrString.isEmpty ? null : _downloadQR,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Print Button (Full Width)
                    ReusableButton(
                      width: double.infinity,
                      hight: 50.h,
                      fontSize: 16.sp,
                      borderSideColor: AppColor.pinkButton,
                      buttonBackgroundColor: AppColor.pinkButton,
                      prefixIcon: _isPrinting 
                          ? SizedBox(
                              width: 20.w,
                              height: 20.w,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Icon(Icons.print, color: Colors.white, size: 20.sp),
                      text: _isPrinting 
                          ? 'Printing...' 
                          : (_qrString.isEmpty 
                              ? 'Generate QR First' 
                              : (_isConnected ? 'Print Now' : 'Select Printer')),
                      textColor: Colors.white,
                      fontWeight: FontWeight.w600,
                      onPressed: _qrString.isEmpty || _isPrinting 
                          ? null 
                          : (_isConnected ? _printQR : _showBluetoothDialog),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                // Debug Section (for troubleshooting)
                if (widget.showInfoPanels)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.bug_report, color: Colors.grey[600], size: 20.sp),
                            SizedBox(width: 8.w),
                            ReusableText(
                              text: 'Debug Info',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[800],
                              fontFamily: AppFont.poppins,
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        _buildDebugItem('QR Code Status: ${_qrString.isEmpty ? "Not Generated" : "Generated (${_qrString.length} chars)"}'),
                        _buildDebugItem('Connection Status: ${_isConnected ? "Connected" : "Not Connected"}'),
                        _buildDebugItem('Download Attempts: $_downloadAttempts'),
                        _buildDebugItem('Print Attempts: $_printAttempts'),
                        _buildDebugItem('Is Generating: $_isGenerating'),
                        _buildDebugItem('Is Printing: $_isPrinting'),
                      ],
                    ),
                  ),
                if (widget.showInfoPanels) SizedBox(height: 16.h),

                // Help Section
                if (widget.showInfoPanels)
                if (widget.showInfoPanels)
                Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue[600], size: 20.sp),
                            SizedBox(width: 8.w),
                            ReusableText(
                              text: 'Instructions',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue[800],
                              fontFamily: AppFont.poppins,
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        _buildHelpItem('• QR code generates automatically when page loads'),
                        _buildHelpItem('• Download saves QR code to your gallery'),
                        _buildHelpItem('• Share allows you to send QR code via any app'),
                        _buildHelpItem('• Print sends QR code to your Bluetooth thermal printer'),
                        _buildHelpItem('• Make sure your printer is turned ON and connected'),
                        _buildHelpItem('• QR code remains available after download for printing'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: ReusableText(
              text: label,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              fontFamily: AppFont.poppins,
            ),
          ),
          Expanded(
            child: ReusableText(
              text: value,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
              fontFamily: AppFont.poppins,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 12.sp,
        color: Colors.blue[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildDebugItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 11.sp,
        color: Colors.grey[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }
}
