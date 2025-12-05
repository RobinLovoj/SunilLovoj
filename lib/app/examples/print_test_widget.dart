import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

/// Simple test widget to verify QR printing works consistently
class PrintTestWidget extends StatefulWidget {
  const PrintTestWidget({Key? key}) : super(key: key);

  @override
  State<PrintTestWidget> createState() => _PrintTestWidgetState();
}

class _PrintTestWidgetState extends State<PrintTestWidget> {
  int _printCount = 0;
  int _downloadCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ReusableText(
          text: 'Print Test',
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
                text: 'QR Print Test',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: AppFont.poppins,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              ReusableText(
                text: 'Test if download and print work consistently',
                fontSize: 14.sp,
                color: Colors.grey[600],
                fontFamily: AppFont.poppins,
              ),
              SizedBox(height: 32.h),

              // Stats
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
                      text: 'Test Statistics',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[800],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'Downloads:',
                                fontSize: 14.sp,
                                color: Colors.blue[700],
                              ),
                              ReusableText(
                                text: '$_downloadCount',
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[800],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'Prints:',
                                fontSize: 14.sp,
                                color: Colors.blue[700],
                              ),
                              ReusableText(
                                text: '$_printCount',
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[800],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
                  text: 'Test QR Download & Print',
                  textColor: Colors.white,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    // Generate unique order data for each test
                    final timestamp = DateTime.now().millisecondsSinceEpoch;
                    
                    FixedQRCodeGenerator.showFixedOrderQRDialog(
                      context: context,
                      orderNumber: 'TEST-ORD-$timestamp',
                      orderId: 'TEST-ORDER-$timestamp',
                      productId: 'TEST-PID-$timestamp',
                      customerName: 'Test Customer',
                      customerPhone: '+1234567890',
                      customerEmail: 'test@example.com',
                      productName: 'Test Product',
                      fabricName: 'Test Fabric',
                      fabricMaterial: '100% Cotton',
                      unit: 'Meter',
                      pId: 'TEST-P-$timestamp',
                      quantity: '1',
                      qrflag: '1',
                      createdTime: DateTime.now(),
                      deliveryDate: DateTime.now().add(Duration(days: 7)),
                      onDownloaded: () {
                        setState(() {
                          _downloadCount++;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Download #$_downloadCount successful!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      onPrinted: () {
                        setState(() {
                          _printCount++;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Print #$_printCount successful!'),
                            backgroundColor: Colors.green,
                          ),
                        );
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
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: 'Test Instructions:',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange[800],
                    ),
                    SizedBox(height: 8.h),
                    _buildInstructionItem('1. Tap "Test QR Download & Print" button'),
                    _buildInstructionItem('2. Wait for QR code to generate'),
                    _buildInstructionItem('3. Tap "Download" button - should work'),
                    _buildInstructionItem('4. Tap "Print QR Label" button - should work'),
                    _buildInstructionItem('5. Repeat multiple times to test consistency'),
                    _buildInstructionItem('6. Check if both download and print work every time'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Reset Button
              Center(
                child: ReusableButton(
                  width: 150.w,
                  hight: 40.h,
                  fontSize: 14.sp,
                  borderSideColor: Colors.grey,
                  buttonBackgroundColor: Colors.grey[100],
                  text: 'Reset Counters',
                  textColor: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                  onPressed: () {
                    setState(() {
                      _downloadCount = 0;
                      _printCount = 0;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Counters reset!'),
                        backgroundColor: Colors.blue,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionItem(String text) {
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



