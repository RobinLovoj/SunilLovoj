import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/utils/enhanced_qr_code_generator.dart';

/// Example usage of the Enhanced QR Code Generator with Bluetooth Printing
/// This shows how to integrate the QR printing functionality into your app
class QRPrintExample extends StatelessWidget {
  const QRPrintExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ReusableText(
          text: 'QR Print Example',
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
                text: 'Enhanced QR Code Printing',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: AppFont.poppins,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              ReusableText(
                text: 'Generate QR codes and print them directly to Bluetooth thermal printers',
                fontSize: 14.sp,
                color: Colors.grey[600],
                fontFamily: AppFont.poppins,
              ),
              SizedBox(height: 32.h),

              // Features List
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
                      text: 'Features:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildFeatureItem('✓ Generate QR codes with order information'),
                    _buildFeatureItem('✓ Download QR codes to gallery'),
                    _buildFeatureItem('✓ Share QR codes via any app'),
                    _buildFeatureItem('✓ Print directly to Bluetooth thermal printers'),
                    _buildFeatureItem('✓ Auto-detect connected printers'),
                    _buildFeatureItem('✓ Support for multiple printer types (TSPL/ESC-POS)'),
                    _buildFeatureItem('✓ Label format matching your requirements'),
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
                  text: 'Try QR Print',
                  textColor: Colors.white,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    // Example usage - replace with your actual data
                    EnhancedQRCodeGenerator.showEnhancedOrderQRDialog(
                      context: context,
                      orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                      productId: 'PID-${DateTime.now().millisecondsSinceEpoch}',
                      customerName: 'John Doe',
                      customerPhone: '+1234567890',
                      customerEmail: 'john.doe@example.com',
                      onDownloaded: () {
                        // Optional: Handle download success
                        print('QR code downloaded successfully');
                      },
                      onPrinted: () {
                        // Optional: Handle print success
                        print('QR code printed successfully');
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),

              // Instructions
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
                      text: 'How to Use:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    SizedBox(height: 8.h),
                    _buildInstructionItem('1. Tap "Try QR Print" button above'),
                    _buildInstructionItem('2. Wait for QR code to generate'),
                    _buildInstructionItem('3. Tap "Print QR Label" button'),
                    _buildInstructionItem('4. Select your Bluetooth printer'),
                    _buildInstructionItem('5. Print will be sent to your thermal printer'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Printer Requirements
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
                      text: 'Printer Requirements:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildRequirementItem('• Bluetooth thermal printer (58mm recommended)'),
                    _buildRequirementItem('• Printer must be paired with your device'),
                    _buildRequirementItem('• Printer should be turned ON and in range'),
                    _buildRequirementItem('• Supported formats: TSPL, ESC-POS'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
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

  Widget _buildInstructionItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: ReusableText(
        text: text,
        fontSize: 13.sp,
        color: Colors.black87,
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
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

