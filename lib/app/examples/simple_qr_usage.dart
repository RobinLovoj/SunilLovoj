import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/widgets/complete_qr_print_ui.dart';

/// Simple usage example for Complete QR Print UI
class SimpleQRUsage extends StatelessWidget {
  const SimpleQRUsage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ReusableText(
          text: 'QR Print Test',
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.poppins,
        ),
        backgroundColor: AppColor.pinkButton,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.qr_code,
                  size: 80.sp,
                  color: AppColor.pinkButton,
                ),
                SizedBox(height: 24.h),
                ReusableText(
                  text: 'Complete QR Print UI',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFont.poppins,
                  color: Colors.black87,
                ),
                SizedBox(height: 8.h),
                ReusableText(
                  text: 'Test download and print functionality',
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  fontFamily: AppFont.poppins,
                ),
                SizedBox(height: 32.h),
                ReusableButton(
                  width: 200.w,
                  hight: 50.h,
                  fontSize: 16.sp,
                  borderSideColor: AppColor.pinkButton,
                  buttonBackgroundColor: AppColor.pinkButton,
                  prefixIcon: Icon(Icons.qr_code, color: Colors.white, size: 20.sp),
                  text: 'Open QR UI',
                  textColor: Colors.white,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CompleteQRPrintUI(
                          orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                          orderId: 'ORDER-${DateTime.now().millisecondsSinceEpoch}',
                          productId: 'PID-${DateTime.now().millisecondsSinceEpoch}',
                          customerName: 'Test Customer',
                          customerPhone: '+1234567890',
                          customerEmail: 'test@example.com',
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
                            print('QR downloaded successfully!');
                          },
                          onPrinted: () {
                            print('QR printed successfully!');
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



