# Enhanced QR Code Printing System

This system provides a complete solution for generating QR codes and printing them directly to Bluetooth thermal printers with the exact label format you requested.

## Features

✅ **QR Code Generation** - Generate QR codes with order information  
✅ **Bluetooth Printing** - Print directly to thermal printers  
✅ **Label Format** - Matches your exact requirements (PID, Product, Customer, QR)  
✅ **Auto-Detection** - Automatically detects connected printers  
✅ **Multiple Formats** - Supports TSPL and ESC-POS printer commands  
✅ **Download & Share** - Save QR codes to gallery and share them  
✅ **User-Friendly UI** - Clean, intuitive interface  

## Quick Start

### 1. Basic Usage

```dart
import 'package:lovoj/app/utils/enhanced_qr_code_generator.dart';

// Show the enhanced QR dialog with printing options
EnhancedQRCodeGenerator.showEnhancedOrderQRDialog(
  context: context,
  orderNumber: 'ORD-12345',
  productId: 'PID-67890',
  customerName: 'John Doe',
  customerPhone: '+1234567890',
  customerEmail: 'john@example.com',
  onDownloaded: () {
    print('QR code downloaded successfully');
  },
  onPrinted: () {
    print('QR code printed successfully');
  },
);
```

### 2. Integration in Your Existing Code

Replace your existing QR code generation calls with the enhanced version:

**Before:**
```dart
QRCodeGenerator.showOrderQRDialog(
  context: context,
  orderNumber: orderNumber,
  productId: productId,
  customerName: customerName,
);
```

**After:**
```dart
EnhancedQRCodeGenerator.showEnhancedOrderQRDialog(
  context: context,
  orderNumber: orderNumber,
  productId: productId,
  customerName: customerName,
  onPrinted: () {
    // Handle successful printing
  },
);
```

## Label Format

The printed label will match your exact requirements:

```
┌─────────────────────────────────┐
│ PID: D107/0F104                 │
│ Product: Sample Product         │
│ Cust: Customer Name             │
│ Order: ORD-12345                │
│                                 │
│                    [QR CODE]    │
└─────────────────────────────────┘
```

## Printer Requirements

- **Type**: Bluetooth thermal printer (58mm recommended)
- **Connection**: Must be paired with your device
- **Status**: Turned ON and in Bluetooth range
- **Formats**: Supports TSPL and ESC-POS commands

## Files Added

1. **`lib/app/widgets/enhanced_qr_print_dialog.dart`** - Enhanced print dialog with preview
2. **`lib/app/utils/enhanced_qr_code_generator.dart`** - Enhanced QR generator with printing
3. **`lib/app/examples/qr_print_example.dart`** - Example usage and demo

## Existing Files (Already Implemented)

- **`lib/app/services/bluetooth_printer_manager.dart`** - Bluetooth printer management
- **`lib/app/widgets/bluetooth_device_dialog.dart`** - Device selection dialog
- **`lib/app/utils/qr_code_generator.dart`** - Original QR generator

## How It Works

1. **QR Generation**: Creates QR code with order information
2. **Preview**: Shows label preview matching your format
3. **Connection Check**: Automatically detects connected printers
4. **Print Options**: 
   - Direct print if printer is connected
   - Device selection if no printer connected
5. **Print Execution**: Sends formatted data to thermal printer

## Troubleshooting

### Printer Not Found
- Ensure printer is paired in Bluetooth settings
- Check if printer is turned ON
- Verify printer is in range
- Try refreshing the device list

### Print Failed
- Check printer paper and ink
- Verify printer is not busy with another job
- Try reconnecting to the printer
- Check if printer supports the command format

### Connection Issues
- Reset Bluetooth connection in app
- Re-pair printer in device settings
- Restart both app and printer

## Customization

You can customize the label format by modifying the print commands in:
- `BluetoothPrinterManager.printOrderLabelTspl()`
- `BluetoothPrinterManager.printOrderLabelEscPos()`

## Testing

Use the example file to test the functionality:
```dart
// Navigate to QRPrintExample widget
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => QRPrintExample()),
);
```

## Support

The system includes comprehensive error handling and user feedback:
- Connection status indicators
- Detailed error messages
- Retry mechanisms
- Fallback printing methods

Your QR printing system is now ready to use! 🎉

