import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/widgets/direct_print_button.dart';

/// Simple test print button to check if printer is working
class TestPrintButton extends StatefulWidget {
  const TestPrintButton({Key? key}) : super(key: key);

  @override
  State<TestPrintButton> createState() => _TestPrintButtonState();
}

class _TestPrintButtonState extends State<TestPrintButton> {
  bool _isPrinting = false;

  @override
  Widget build(BuildContext context) {
    return ReusableButton(
      width: 200.w,
      hight: 50.h,
      fontSize: 16.sp,
      borderSideColor: Colors.orange,
      buttonBackgroundColor: Colors.orange,
      prefixIcon: Icon(
        _isPrinting ? Icons.hourglass_empty : Icons.print,
        color: Colors.white,
        size: 20.sp,
      ),
      text: _isPrinting ? 'Testing...' : 'Test Print',
      textColor: Colors.white,
      fontWeight: FontWeight.w600,
      onPressed: _isPrinting ? null : _testPrint,
    );
  }

  Future<void> _testPrint() async {
    setState(() {
      _isPrinting = true;
    });

    try {
      final success = await DirectPrint.testPrint();
      
      if (mounted) {
        if (success) {
          ReusableSnackbar(
            message: 'Test print successful! Check your SHREYANS printer.',
            isDefault: false,
          ).showSnackMessage();
        } else {
          ReusableSnackbar(
            message: 'Test print failed. Check printer connection and paper.',
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }
      }
    } catch (e) {
      if (mounted) {
        ReusableSnackbar(
          message: 'Test error: $e',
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
}
