import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:permission_handler/permission_handler.dart';

/// Super simple test print - no complex logic
class SimpleTestPrint extends StatefulWidget {
  const SimpleTestPrint({Key? key}) : super(key: key);

  @override
  State<SimpleTestPrint> createState() => _SimpleTestPrintState();
}

class _SimpleTestPrintState extends State<SimpleTestPrint> {
  bool _isPrinting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Print'),
        backgroundColor: AppColor.pinkButton,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SHREYANS Printer Test',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 32.h),
            
            ReusableButton(
              width: 200.w,
              hight: 50.h,
              fontSize: 16.sp,
              borderSideColor: Colors.red,
              buttonBackgroundColor: Colors.red,
              prefixIcon: Icon(
                _isPrinting ? Icons.hourglass_empty : Icons.print,
                color: Colors.white,
                size: 20.sp,
              ),
              text: _isPrinting ? 'Printing...' : 'SIMPLE TEST PRINT',
              textColor: Colors.white,
              fontWeight: FontWeight.w600,
              onPressed: _isPrinting ? null : _simplePrint,
            ),
            
            SizedBox(height: 20.h),
            
            Text(
              'Make sure:\n• Printer is ON\n• Paper is loaded\n• Bluetooth is enabled',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _simplePrint() async {
    setState(() {
      _isPrinting = true;
    });

    try {
      // Step 1: Check permissions
      final scanPermission = await Permission.bluetoothScan.request();
      final connectPermission = await Permission.bluetoothConnect.request();
      
      if (!scanPermission.isGranted || !connectPermission.isGranted) {
        ReusableSnackbar(
          message: 'Bluetooth permissions required',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      // Step 2: Get paired devices
      final devices = await PrintBluetoothThermal.pairedBluetooths;
      if (devices.isEmpty) {
        ReusableSnackbar(
          message: 'No paired devices found',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      // Step 3: Use first device
      final device = devices.first;
      print('Using device: ${device.name} (${device.macAdress})');

      // Step 4: Disconnect any existing connection
      try {
        await PrintBluetoothThermal.disconnect;
        await Future.delayed(const Duration(seconds: 2));
      } catch (e) {
        print('No previous connection: $e');
      }

      // Step 5: Connect
      print('Connecting...');
      final connected = await PrintBluetoothThermal.connect(
        macPrinterAddress: device.macAdress,
      );

      if (!connected) {
        ReusableSnackbar(
          message: 'Failed to connect to printer',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      print('Connected!');

      // Step 6: Wait
      await Future.delayed(const Duration(seconds: 2));

      // Step 7: Print simple text
      final bytes = <int>[];
      
      // Initialize printer
      bytes.addAll([27, 64]); // ESC @
      
      // Print text
      bytes.addAll('HELLO WORLD\n'.codeUnits);
      bytes.addAll('TEST PRINT\n'.codeUnits);
      bytes.addAll('WORKING!\n'.codeUnits);
      
      // Feed paper
      bytes.addAll([27, 100, 3]); // ESC d 3 - Cut paper

      print('Sending ${bytes.length} bytes to printer');

      // Send to printer
      final success = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          print('Print timeout');
          return false;
        },
      );

      print('Print result: $success');

      if (success) {
        ReusableSnackbar(
          message: 'Print sent! Check your printer.',
          isDefault: false,
        ).showSnackMessage();
      } else {
        ReusableSnackbar(
          message: 'Print failed!',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
      }

    } catch (e) {
      print('Error: $e');
      ReusableSnackbar(
        message: 'Error: $e',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
    } finally {
      if (mounted) {
        setState(() {
          _isPrinting = false;
        });
      }
    }
  }
}



