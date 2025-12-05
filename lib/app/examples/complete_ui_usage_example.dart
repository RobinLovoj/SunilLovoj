import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/widgets/complete_qr_print_ui.dart';

/// Complete QR Print UI Usage Example
/// This shows how to use the complete QR print UI widget
class CompleteUIUsageExample extends StatelessWidget {
  const CompleteUIUsageExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ReusableText(
          text: 'Complete QR Print UI',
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
                text: 'Complete QR Print UI',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: AppFont.poppins,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              ReusableText(
                text: 'Complete interface with QR generation, download, share, and print functionality',
                fontSize: 14.sp,
                color: Colors.grey[600],
                fontFamily: AppFont.poppins,
              ),
              SizedBox(height: 32.h),

              // Features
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
                      text: 'Features Included:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.green[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildFeatureItem('✅ Complete QR code generation'),
                    _buildFeatureItem('✅ Download to gallery'),
                    _buildFeatureItem('✅ Share via any app'),
                    _buildFeatureItem('✅ Bluetooth printing'),
                    _buildFeatureItem('✅ Connection status monitoring'),
                    _buildFeatureItem('✅ Error handling and retry'),
                    _buildFeatureItem('✅ Beautiful UI design'),
                    _buildFeatureItem('✅ Order information display'),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Usage Example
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
                      text: 'Usage:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildUsageItem('1. Navigate to CompleteQRPrintUI widget'),
                    _buildUsageItem('2. Provide all required parameters'),
                    _buildUsageItem('3. QR code generates automatically'),
                    _buildUsageItem('4. Use download, share, or print buttons'),
                    _buildUsageItem('5. All functionality works seamlessly'),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Test Button
              Center(
                child: ReusableButton(
                  width: 250.w,
                  hight: 50.h,
                  fontSize: 16.sp,
                  borderSideColor: AppColor.pinkButton,
                  buttonBackgroundColor: AppColor.pinkButton,
                  prefixIcon: Icon(Icons.qr_code, color: Colors.white, size: 20.sp),
                  text: 'Open Complete QR UI',
                  textColor: Colors.white,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    // Navigate to complete QR print UI
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CompleteQRPrintUI(
                          orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                          orderId: 'ORDER-${DateTime.now().millisecondsSinceEpoch}',
                          productId: 'PID-${DateTime.now().millisecondsSinceEpoch}',
                          customerName: 'John Doe',
                          customerPhone: '+1234567890',
                          customerEmail: 'john.doe@example.com',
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
                            print('QR code downloaded successfully!');
                          },
                          onPrinted: () {
                            print('QR code printed successfully!');
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),

              // Code Example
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
                    ReusableText(
                      text: 'Code Example:',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: ReusableText(
                        text: '''Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => CompleteQRPrintUI(
      orderNumber: 'ORD-12345',
      orderId: 'ORDER-12345',
      productId: 'PID-67890',
      customerName: 'John Doe',
      onDownloaded: () => print('Downloaded!'),
      onPrinted: () => print('Printed!'),
    ),
  ),
);''',
                        fontSize: 10.sp,
                        color: Colors.white,
                        fontFamily: 'monospace',
                      ),
                    ),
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
        color: Colors.green[700],
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildUsageItem(String text) {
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
}



