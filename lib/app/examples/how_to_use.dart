import 'package:flutter/material.dart';
import 'package:lovoj/app/widgets/direct_print_button.dart';

/// How to use the print functionality in your existing code
class HowToUse {
  
  /// Method 1: Use the DirectPrint class directly in your existing button
  static Future<void> printFromExistingButton(String productId) async {
    // Just call this function from your existing button's onPressed
    final success = await DirectPrint.printSlip(productId);
    
    if (success) {
      print('Print successful!');
      // Show success message
    } else {
      print('Print failed!');
      // Show error message
    }
  }
  
  /// Method 2: Print with QR code on right side
  static Future<void> printWithQR(String productId, String qrCodeBase64) async {
    final success = await DirectPrint.printSlipWithQR(productId, qrCodeBase64);
    
    if (success) {
      print('Print with QR successful!');
    } else {
      print('Print with QR failed!');
    }
  }
  
  /// Method 3: Use the DirectPrintButton widget
  static Widget getPrintButton(String productId) {
    return DirectPrintButton(productId: productId);
  }
}

/// USAGE EXAMPLES:
/// 
/// 1. In your existing button's onPressed (simple print):
/// ```dart
/// onPressed: () async {
///   final success = await DirectPrint.printSlip('mkjdsnfjdn');
///   if (success) {
///     // Show success message
///   } else {
///     // Show error message
///   }
/// }
/// ```
/// 
/// 2. Print with QR code on right side:
/// ```dart
/// onPressed: () async {
///   final success = await DirectPrint.printSlipWithQR('mkjdsnfjdn', qrCodeBase64);
///   if (success) {
///     // Show success message
///   } else {
///     // Show error message
///   }
/// }
/// ```
/// 
/// 3. Or replace your existing button with:
/// ```dart
/// DirectPrintButton(productId: 'mkjdsnfjdn')
/// ```
/// 
/// 4. Or use the helper function:
/// ```dart
/// onPressed: () => HowToUse.printFromExistingButton('mkjdsnfjdn')
/// ```