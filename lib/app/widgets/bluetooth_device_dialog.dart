import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:lovoj/app/services/bluetooth_printer_manager.dart';

class BluetoothDeviceDialog extends StatefulWidget {
  final String orderNumber;
  final String productId;
  final String customerName;
  final String? qrCodeBase64; // QR code image as base64
  final VoidCallback? onPrintSuccess;
  final VoidCallback? onPrintFailed;

  const BluetoothDeviceDialog({
    Key? key,
    required this.orderNumber,
    required this.productId,
    required this.customerName,
    this.qrCodeBase64,
    this.onPrintSuccess,
    this.onPrintFailed,
  }) : super(key: key);

  @override
  State<BluetoothDeviceDialog> createState() => _BluetoothDeviceDialogState();
}

class _BluetoothDeviceDialogState extends State<BluetoothDeviceDialog> {
  final BluetoothPrinterManager _printerManager = BluetoothPrinterManager();
  List<BluetoothInfo> _devices = [];
  bool _isLoading = true;
  bool _isConnecting = false;
  String? _selectedDeviceMac;
  String? _selectedDeviceName;
  bool _isBluetoothEnabled = true;
  // bool _permissionsDenied = false; // reserved

  @override
  void initState() {
    super.initState();
    _checkBluetoothStatusAndLoadDevices();
  }

  Future<void> _loadDevices() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final devices = await _printerManager.getPairedDevices();
      
      // Debug: Print device information
      for (var device in devices) {
        print('Device found: Name="${device.name}", MAC="${device.macAdress}"');
      }
      
      setState(() {
        _devices = devices;
        _isLoading = false;
        _isBluetoothEnabled = true;
        // _permissionsDenied = false;
      });
    } catch (e) {
      final isBtOff = e.toString().contains('bluetooth_disabled');
      setState(() {
        _isLoading = false;
        _isBluetoothEnabled = !isBtOff;
        // _permissionsDenied = !isBtOff;
        _devices = [];
      });
    }
  }

  Future<void> _checkBluetoothStatusAndLoadDevices() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Load devices directly - the permission check will handle Bluetooth state
      await _loadDevices();
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isBluetoothEnabled = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading devices: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _retryPrintWithAlternative() async {
    setState(() {
      _isConnecting = true;
    });

    try {
      // Try alternative ESC/POS method
      final printSuccess = await _printerManager.printOrderLabelEscPos(
        orderNumber: widget.orderNumber,
        productId: widget.productId,
        customerName: widget.customerName,
      );

      if (mounted) {
        if (printSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Print sent successfully using alternative method!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          widget.onPrintSuccess?.call();
          await Future.delayed(const Duration(milliseconds: 500));
          if (mounted) {
            Navigator.of(context).pop();
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Print failed with both methods. Please check printer settings.'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Print error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isConnecting = false;
        });
      }
    }
  }

  String _getDeviceDisplayName(BluetoothInfo device) {
    // Try to get a meaningful name
    String name = device.name.trim();
    
    if (name.isNotEmpty) {
      // Clean up the name - remove extra spaces and make it readable
      name = name.replaceAll(RegExp(r'\s+'), ' ');
      return name;
    }
    
    // If name is empty, try to generate a name from MAC address
    String mac = device.macAdress;
    if (mac.isNotEmpty) {
      // Take last 4 characters of MAC as identifier
      String lastFour = mac.length >= 4 ? mac.substring(mac.length - 4) : mac;
      return 'Bluetooth Device ($lastFour)';
    }
    
    return 'Unknown Device';
  }

  IconData _getDeviceIcon(BluetoothInfo device) {
    String name = device.name.toLowerCase();
    
    // Printer devices
    if (name.contains('printer') || name.contains('print') || 
        name.contains('thermal') || name.contains('p58') || 
        name.contains('58mm') || name.contains('pos')) {
      return Icons.print;
    } 
    // Audio devices
    else if (name.contains('headphone') || name.contains('headset') || 
             name.contains('earphone') || name.contains('buds')) {
      return Icons.headphones;
    } 
    else if (name.contains('speaker') || name.contains('sound') || 
             name.contains('audio') || name.contains('music')) {
      return Icons.speaker;
    } 
    // Computer peripherals
    else if (name.contains('mouse') || name.contains('keyboard') || 
             name.contains('trackpad') || name.contains('pad')) {
      return Icons.computer;
    }
    // Phone/Tablet
    else if (name.contains('phone') || name.contains('mobile') || 
             name.contains('tablet') || name.contains('ipad')) {
      return Icons.phone_android;
    }
    // Watch/Fitness
    else if (name.contains('watch') || name.contains('band') || 
             name.contains('fitness') || name.contains('mi band')) {
      return Icons.watch;
    }
    // Car/Auto
    else if (name.contains('car') || name.contains('auto') || 
             name.contains('vehicle') || name.contains('honda') || 
             name.contains('toyota') || name.contains('suzuki')) {
      return Icons.directions_car;
    }
    // Default Bluetooth icon
    else {
      return Icons.bluetooth;
    }
  }

  Future<void> _connectAndPrint() async {
    if (_selectedDeviceMac == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a Bluetooth device first'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isConnecting = true;
    });

    try {
      // Connect to selected device
      final connected = await _printerManager.connectToDevice(
        _selectedDeviceMac!,
        _selectedDeviceName!,
      );

      if (connected) {
        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Connected! Printing...'),
              backgroundColor: Colors.green,
            ),
          );
        }

        // Print the order label
        final printSuccess = await _printerManager.printOrderLabelTspl(
          orderNumber: widget.orderNumber,
          productId: widget.productId,
          customerName: widget.customerName,
          qrCodeBase64: widget.qrCodeBase64, // Pass QR code image
        );

        if (mounted) {
          if (printSuccess) {
            // Show success message
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Print sent to Bluetooth printer successfully!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
            
            // Call success callback
            widget.onPrintSuccess?.call();
            
            // Close dialog after a short delay
            await Future.delayed(const Duration(milliseconds: 500));
            if (mounted) {
              Navigator.of(context).pop();
            }
          } else {
            // Show error with retry option
            if (mounted) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Print Failed'),
                  content: const Text('Failed to print. This could be due to:\n\n• Printer not connected\n• Wrong printer type\n• Paper out\n• Printer error'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        Navigator.of(context).pop();
                        // Try alternative print method
                        await _retryPrintWithAlternative();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            widget.onPrintFailed?.call();
          }
        }
      } else {
        if (mounted) {
          // Show detailed connection error dialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Connection Failed'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Failed to connect to the selected device. This could be due to:'),
                  const SizedBox(height: 12),
                  const Text('• Device is turned OFF'),
                  const Text('• Device is out of range'),
                  const Text('• Device is already connected to another app'),
                  const Text('• Bluetooth permissions not granted'),
                  const Text('• Device needs to be re-paired'),
                  const SizedBox(height: 12),
                  const Text('Try these solutions:'),
                  const SizedBox(height: 8),
                  const Text('1. Turn device ON and ensure it\'s in pairing mode'),
                  const Text('2. Move closer to the device'),
                  const Text('3. Re-pair the device in Bluetooth settings'),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    // Try to open Bluetooth settings
                    await _printerManager.openBluetoothSettings();
                  },
                  child: const Text('Open Bluetooth Settings'),
                ),
              ],
            ),
          );
          widget.onPrintFailed?.call();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
        widget.onPrintFailed?.call();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isConnecting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.95,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
          maxWidth: 400,
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Icon(
                  Icons.bluetooth,
                  color: Colors.blue,
                  size: 28,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Select Bluetooth Device',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _loadDevices,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh Devices',
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Order Info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order: ${widget.orderNumber}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text('Product ID: ${widget.productId}'),
                  if (widget.customerName.isNotEmpty)
                    Text('Customer: ${widget.customerName}'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            
            // Info about paired devices
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[600], size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This app shows only paired Bluetooth devices. To add your printer, pair it first in Bluetooth settings.',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Device List
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : !_isBluetoothEnabled
                      ? SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.bluetooth_disabled,
                                  size: 64,
                                  color: Colors.red,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Bluetooth is Disabled',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Please enable Bluetooth to connect to your printer',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    await _printerManager.requestEnableBluetooth();
                                  },
                                  icon: const Icon(Icons.bluetooth),
                                  label: const Text('Turn On Bluetooth'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                OutlinedButton.icon(
                                  onPressed: _checkBluetoothStatusAndLoadDevices,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Refresh'),
                                ),
                              ],
                            ),
                          ),
                        )
                  : _devices.isEmpty
                      ? SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.bluetooth_searching,
                                  size: 64,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'No paired devices found',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Please pair your printer in Bluetooth settings first',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Make sure your printer is turned ON and in pairing mode',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    await _printerManager.requestEnableBluetooth();
                                  },
                                  icon: const Icon(Icons.settings_bluetooth),
                                  label: const Text('Turn On / Manage Bluetooth'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                OutlinedButton.icon(
                                  onPressed: _checkBluetoothStatusAndLoadDevices,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Refresh Devices'),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: _devices.length,
                          itemBuilder: (context, index) {
                            final device = _devices[index];
                            final isSelected = _selectedDeviceMac == device.macAdress;
                            
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              elevation: isSelected ? 4 : 1,
                              color: isSelected ? Colors.blue[50] : null,
                              child: ListTile(
                                leading: Icon(
                                  _getDeviceIcon(device),
                                  color: isSelected ? Colors.blue : Colors.grey[600],
                                ),
                                title: Text(
                                  _getDeviceDisplayName(device),
                                  style: TextStyle(
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    color: isSelected ? Colors.blue : null,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'MAC: ${device.macAdress}',
                                      style: TextStyle(
                                        color: isSelected ? Colors.blue[700] : Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (device.name.toLowerCase().contains('printer') || 
                                        device.name.toLowerCase().contains('print') ||
                                        device.name.toLowerCase().contains('thermal'))
                                      Text(
                                        '✓ Printer Device',
                                        style: TextStyle(
                                          color: Colors.green[600],
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                  ],
                                ),
                                trailing: isSelected
                                    ? const Icon(
                                        Icons.check_circle,
                                        color: Colors.blue,
                                      )
                                    : null,
                                onTap: () async {
                                  setState(() {
                                    _selectedDeviceMac = device.macAdress;
                                    _selectedDeviceName = device.name;
                                  });
                                  
                                  // Test connection when device is selected
                                  if (kDebugMode) {
                                    print('Testing connection to ${device.name}...');
                                  }
                                },
                              ),
                            );
                          },
                        ),
            ),
            
            const SizedBox(height: 20),
            
            // Action Buttons
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Pair new device button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await _printerManager.openBluetoothSettings();
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Pair New Device'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: BorderSide(color: Colors.blue),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                
                // Cleanup connection button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      // Show confirmation dialog
                      bool? confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Reset Connection'),
                          content: const Text('This will disconnect from current printer and clear connection data. You may need to re-pair the device. Continue?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text('Reset'),
                            ),
                          ],
                        ),
                      );
                      
                      if (confirmed == true) {
                        await _printerManager.cleanupConnection();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Connection reset successfully'),
                              backgroundColor: Colors.green,
                            ),
                          );
                          _checkBluetoothStatusAndLoadDevices();
                        }
                      }
                    },
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Reset Connection'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange,
                      side: BorderSide(color: Colors.orange),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isConnecting ? null : () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isConnecting || _selectedDeviceMac == null
                            ? null
                            : _connectAndPrint,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: _isConnecting
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text('Connecting...'),
                                ],
                              )
                            : const Text('Connect & Print'),
                      ),
                    ),

                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
