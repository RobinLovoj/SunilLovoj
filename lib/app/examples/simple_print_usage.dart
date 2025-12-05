import 'package:lovoj/app/widgets/direct_print_button.dart';

/// Simple usage examples for printing
class SimplePrintUsage {
  
  /// Method 1: Test print first (recommended)
  static Future<void> testPrintFirst() async {
    final success = await DirectPrint.testPrint();
    
    if (success) {
      print('Test print successful! Printer is working.');
    } else {
      print('Test print failed! Check printer connection.');
    }
  }
  
  /// Method 2: Print simple slip
  static Future<void> printSimpleSlip(String productId) async {
    final success = await DirectPrint.printSlip(productId);
    
    if (success) {
      print('Print successful!');
    } else {
      print('Print failed!');
    }
  }
  
  /// Method 3: Print with QR code
  static Future<void> printWithQR(String productId, String qrCodeBase64) async {
    final success = await DirectPrint.printSlipWithQR(productId, qrCodeBase64);
    
    if (success) {
      print('Print with QR successful!');
    } else {
      print('Print with QR failed!');
    }
  }
}

/// USAGE IN YOUR EXISTING CODE:
/// 
/// 1. Test print first (recommended):
/// ```dart
/// onPressed: () async {
///   await SimplePrintUsage.testPrintFirst();
/// }
/// ```
/// 
/// 2. Simple print:
/// ```dart
/// onPressed: () async {
///   await SimplePrintUsage.printSimpleSlip('mkjdsnfjdn');
/// }
/// ```
/// 
/// 3. Print with QR:
/// ```dart
/// onPressed: () async {
///   await SimplePrintUsage.printWithQR('mkjdsnfjdn', qrCodeBase64);
/// }
/// ```
