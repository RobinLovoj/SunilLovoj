import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

/// Fixed QR Code Generator Example
/// This shows how to use the fixed version that properly generates QR codes and handles printing
class FixedQRPrintExample extends StatelessWidget {
  const FixedQRPrintExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ReusableText(
          text: 'Fixed QR Print Example',
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.poppins,
        ),
        backgroundColor: AppColor.pinkButton,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              ReusableText(
                text: 'Fixed QR Code Printing',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: AppFont.poppins,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              ReusableText(
                text: 'This version fixes QR generation and printing issues',
                fontSize: 14.sp,
                color: Colors.grey[600],
                fontFamily: AppFont.poppins,
              ),
              SizedBox(height: 32.h),

              // Issues Fixed
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: 'Issues Fixed:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.green[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildFixedItem('✅ QR code generation now works properly'),
                    _buildFixedItem('✅ Automatic QR generation when dialog opens'),
                    _buildFixedItem('✅ Retry mechanism for failed QR generation'),
                    _buildFixedItem('✅ Fixed connection status caching issues'),
                    _buildFixedItem('✅ Force refresh connection status'),
                    _buildFixedItem('✅ Better error handling and user feedback'),
                    _buildFixedItem('✅ Print works consistently after first connection'),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Example Button
              Center(
                child: ReusableButton(
                  width: 200.w,
                  hight: 50.h,
                  fontSize: 16.sp,
                  borderSideColor: AppColor.pinkButton,
                  buttonBackgroundColor: AppColor.pinkButton,
                  prefixIcon: Icon(Icons.qr_code, color: Colors.white, size: 20.sp),
                  text: 'Try Fixed QR Print',
                  textColor: Colors.white,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    // Example usage with all required parameters
                    FixedQRCodeGenerator.showFixedOrderQRDialog(
                      context: context,
                      orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                      orderId: 'ORDER-${DateTime.now().millisecondsSinceEpoch}', // Required for QR generation
                      productId: 'PID-${DateTime.now().millisecondsSinceEpoch}',
                      customerName: 'John Doe',
                      customerPhone: '+1234567890',
                      customerEmail: 'john.doe@example.com',
                      // Optional parameters for QR generation
                      productName: 'Sample Product',
                      fabricName: 'Cotton',
                      fabricMaterial: '100% Cotton',
                      unit: 'Meter',
                      pId: 'P-001',
                      quantity: '2',
                      qrflag: '1',
                      createdTime: DateTime.now(),
                      deliveryDate: DateTime.now().add(Duration(days: 7)),
                      onDownloaded: () {
                        print('QR code downloaded successfully');
                      },
                      onPrinted: () {
                        print('QR code printed successfully');
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),

              // Usage Instructions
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
                    ReusableText(
                      text: 'How to Use:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildInstructionItem('1. Call FixedQRCodeGenerator.showFixedOrderQRDialog()'),
                    _buildInstructionItem('2. Provide all required parameters (orderNumber, orderId, productId, customerName)'),
                    _buildInstructionItem('3. QR code will generate automatically when dialog opens'),
                    _buildInstructionItem('4. If QR generation fails, retry button will appear'),
                    _buildInstructionItem('5. Tap "Print QR Label" to print to Bluetooth printer'),
                    _buildInstructionItem('6. Connection status is refreshed automatically'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Key Differences
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: 'Key Differences from Original:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildDifferenceItem('• Requires orderId parameter for QR generation'),
                    _buildDifferenceItem('• Automatically triggers QR generation on dialog open'),
                    _buildDifferenceItem('• Better error handling with retry mechanism'),
                    _buildDifferenceItem('• Fixed connection status caching issues'),
                    _buildDifferenceItem('• Force refresh connection status method'),
                    _buildDifferenceItem('• More reliable printing after first connection'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFixedItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 13.sp,
        color: Colors.green[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildInstructionItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 13.sp,
        color: Colors.blue[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildDifferenceItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 13.sp,
        color: Colors.orange[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }
}



