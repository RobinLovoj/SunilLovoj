import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:permission_handler/permission_handler.dart';

/// Direct print function - no widget, just works
class DirectPrint {
  static Future<bool> printSlip(String productId) async {
    try {
      // Step 1: Check permissions
      final scanPermission = await Permission.bluetoothScan.request();
      final connectPermission = await Permission.bluetoothConnect.request();
      
      if (!scanPermission.isGranted || !connectPermission.isGranted) {
        print('Bluetooth permissions required');
        return false;
      }

      // Step 2: Get paired devices
      final devices = await PrintBluetoothThermal.pairedBluetooths;
      if (devices.isEmpty) {
        print('No paired devices found');
        return false;
      }

      // Step 3: Find SHREYANS printer
      var targetDevice = devices.firstWhere(
        (d) => d.name.toLowerCase().contains('shreyans'),
        orElse: () => devices.first,
      );

      print('Found device: ${targetDevice.name} (${targetDevice.macAdress})');

      // Step 4: Disconnect any existing connection
      try {
        await PrintBluetoothThermal.disconnect;
        await Future.delayed(const Duration(seconds: 1));
      } catch (e) {
        print('No previous connection to disconnect: $e');
      }

      // Step 5: Connect to printer
      print('Connecting to ${targetDevice.name}...');
      final connected = await PrintBluetoothThermal.connect(
        macPrinterAddress: targetDevice.macAdress,
      );

      if (!connected) {
        print('Failed to connect to printer');
        return false;
      }

      print('Connected successfully!');

      // Step 6: Wait for connection to stabilize
      await Future.delayed(const Duration(seconds: 1));

      // Step 7: Print the slip
      return await _printSlip(productId);
      
    } catch (e) {
      print('Print error: $e');
      return false;
    }
  }

  static Future<bool> _printSlip(String productId) async {
    try {
      final bytes = <int>[];

      // Initialize printer
      bytes.addAll([27, 64]); // ESC @

      // Print slip content
      bytes.addAll('PID: $productId\n'.codeUnits);
      bytes.addAll('inndn: $productId\n'.codeUnits);
      
      // Add spacing
      bytes.addAll('\n\n'.codeUnits);
      
      // Cut paper
      bytes.addAll([27, 100, 3]); // ESC d 3

      print('Sending ${bytes.length} bytes to printer');

      // Send to printer with timeout
      final success = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          print('Print timeout');
          return false;
        },
      );

      print('Print result: $success');
      return success;
      
    } catch (e) {
      print('Print slip error: $e');
      return false;
    }
  }

  // Simple test print method
  static Future<bool> testPrint() async {
    try {
      // Step 1: Check permissions
      final scanPermission = await Permission.bluetoothScan.request();
      final connectPermission = await Permission.bluetoothConnect.request();
      
      if (!scanPermission.isGranted || !connectPermission.isGranted) {
        print('Bluetooth permissions required');
        return false;
      }

      // Step 2: Get paired devices
      final devices = await PrintBluetoothThermal.pairedBluetooths;
      if (devices.isEmpty) {
        print('No paired devices found');
        return false;
      }

      // Step 3: Find SHREYANS printer
      var targetDevice = devices.firstWhere(
        (d) => d.name.toLowerCase().contains('shreyans'),
        orElse: () => devices.first,
      );

      print('Found device: ${targetDevice.name} (${targetDevice.macAdress})');

      // Step 4: Disconnect any existing connection
      try {
        await PrintBluetoothThermal.disconnect;
        await Future.delayed(const Duration(seconds: 1));
      } catch (e) {
        print('No previous connection to disconnect: $e');
      }

      // Step 5: Connect to printer
      print('Connecting to ${targetDevice.name}...');
      final connected = await PrintBluetoothThermal.connect(
        macPrinterAddress: targetDevice.macAdress,
      );

      if (!connected) {
        print('Failed to connect to printer');
        return false;
      }

      print('Connected successfully!');

      // Step 6: Wait for connection to stabilize
      await Future.delayed(const Duration(seconds: 1));

      // Step 7: Test print
      return await _testPrint();
      
    } catch (e) {
      print('Test print error: $e');
      return false;
    }
  }

  static Future<bool> _testPrint() async {
    try {
      final bytes = <int>[];

      // Initialize printer
      bytes.addAll([27, 64]); // ESC @
      
      // Feed paper
      bytes.addAll([27, 100, 2]); // ESC d 2 - Feed 2 lines
      
      // Print test text
      bytes.addAll('TEST PRINT\n'.codeUnits);
      bytes.addAll('SHREYANS PRINTER\n'.codeUnits);
      bytes.addAll('WORKING!\n'.codeUnits);
      
      // Feed paper and cut
      bytes.addAll([27, 100, 3]); // ESC d 3 - Cut paper

      print('Sending test print ${bytes.length} bytes to printer');

      // Send to printer with timeout
      final success = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          print('Test print timeout');
          return false;
        },
      );

      print('Test print result: $success');
      return success;
      
    } catch (e) {
      print('Test print error: $e');
      return false;
    }
  }

  // New method to print with QR code on right side
  static Future<bool> printSlipWithQR(String productId, String qrCodeBase64) async {
    try {
      // Step 1: Check permissions
      final scanPermission = await Permission.bluetoothScan.request();
      final connectPermission = await Permission.bluetoothConnect.request();
      
      if (!scanPermission.isGranted || !connectPermission.isGranted) {
        print('Bluetooth permissions required');
        return false;
      }

      // Step 2: Get paired devices
      final devices = await PrintBluetoothThermal.pairedBluetooths;
      if (devices.isEmpty) {
        print('No paired devices found');
        return false;
      }

      // Step 3: Find SHREYANS printer
      var targetDevice = devices.firstWhere(
        (d) => d.name.toLowerCase().contains('shreyans'),
        orElse: () => devices.first,
      );

      print('Found device: ${targetDevice.name} (${targetDevice.macAdress})');

      // Step 4: Disconnect any existing connection
      try {
        await PrintBluetoothThermal.disconnect;
        await Future.delayed(const Duration(seconds: 1));
      } catch (e) {
        print('No previous connection to disconnect: $e');
      }

      // Step 5: Connect to printer
      print('Connecting to ${targetDevice.name}...');
      final connected = await PrintBluetoothThermal.connect(
        macPrinterAddress: targetDevice.macAdress,
      );

      if (!connected) {
        print('Failed to connect to printer');
        return false;
      }

      print('Connected successfully!');

      // Step 6: Wait for connection to stabilize
      await Future.delayed(const Duration(seconds: 1));

      // Step 7: Print the slip with QR code
      return await _printSlipWithQR(productId, qrCodeBase64);
      
    } catch (e) {
      print('Print with QR error: $e');
      return false;
    }
  }

  static Future<bool> _printSlipWithQR(String productId, String qrCodeBase64) async {
    try {
      final bytes = <int>[];

      // Initialize printer
      bytes.addAll([27, 64]); // ESC @
      
      // Feed paper first to ensure proper positioning
      bytes.addAll([27, 100, 2]); // ESC d 2 - Feed 2 lines
      
      // Set character size (normal)
      bytes.addAll([27, 33, 0]); // ESC ! 0 - Normal size
      
      // Print simple text first (without QR code)
      bytes.addAll('PID: $productId\n'.codeUnits);
      bytes.addAll('inndn: $productId\n'.codeUnits);
      
      // Add some spacing
      bytes.addAll('\n\n'.codeUnits);
      
      // Feed paper and cut
      bytes.addAll([27, 100, 3]); // ESC d 3 - Cut paper

      print('Sending ${bytes.length} bytes to printer');

      // Send to printer with timeout
      final success = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          print('Print timeout');
          return false;
        },
      );

      print('Print result: $success');
      return success;
      
    } catch (e) {
      print('Print slip with QR error: $e');
      return false;
    }
  }

}

/// Direct print button - no complex logic, just works
class DirectPrintButton extends StatefulWidget {
  final String productId;

  const DirectPrintButton({
    Key? key,
    required this.productId,
  }) : super(key: key);

  @override
  State<DirectPrintButton> createState() => _DirectPrintButtonState();
}

class _DirectPrintButtonState extends State<DirectPrintButton> {
  bool _isPrinting = false;

  @override
  Widget build(BuildContext context) {
    return ReusableButton(
      width: 200.w,
      hight: 50.h,
      fontSize: 16.sp,
      borderSideColor: AppColor.pinkButton,
      buttonBackgroundColor: AppColor.pinkButton,
      prefixIcon: Icon(
        _isPrinting ? Icons.hourglass_empty : Icons.print,
        color: Colors.white,
        size: 20.sp,
      ),
      text: _isPrinting ? 'Printing...' : 'Print Now',
      textColor: Colors.white,
      fontWeight: FontWeight.w600,
      onPressed: _isPrinting ? null : _printDirectly,
    );
  }

  Future<void> _printDirectly() async {
    setState(() {
      _isPrinting = true;
    });

    try {
      final success = await DirectPrint.printSlip(widget.productId);
      
      if (mounted) {
        if (success) {
          ReusableSnackbar(
            message: 'Print successful! Check your SHREYANS printer.',
            isDefault: false,
          ).showSnackMessage();
        } else {
          ReusableSnackbar(
            message: 'Print failed. Check printer connection and paper.',
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }
      }
    } catch (e) {
      if (mounted) {
        ReusableSnackbar(
          message: 'Error: $e',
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
