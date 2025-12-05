import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:android_intent_plus/android_intent.dart';

class BluetoothPrinterManager {
  static final BluetoothPrinterManager _instance = BluetoothPrinterManager._internal();
  factory BluetoothPrinterManager() => _instance;
  BluetoothPrinterManager._internal();

  String? _cachedMac;
  String? _cachedName;
  bool? _lastConnectionStatus;
  DateTime? _lastConnectionCheck;

  static const String _prefMac = 'bt_printer_mac';
  static const String _prefName = 'bt_printer_name';

  Future<void> _loadCache() async {
    if (_cachedMac != null && _cachedName != null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      _cachedMac = prefs.getString(_prefMac);
      _cachedName = prefs.getString(_prefName);
    } catch (_) {}
  }

  /// Connect to a specific device by MAC address (used by in-app device dialog)
  Future<bool> connectToDevice(String macAddress, String deviceName) async {
    try {
      if (kDebugMode) {
        print('BT connectToDevice: Attempting to connect to $deviceName ($macAddress)');
      }

      final permissionsOk = await ensurePermissions();
      if (!permissionsOk) {
        if (kDebugMode) {
          print('BT connectToDevice: Permissions not granted or Bluetooth not enabled');
        }
        return false;
      }

      // Clean previous connection
      try {
        await PrintBluetoothThermal.disconnect;
        _lastConnectionStatus = false;
        _lastConnectionCheck = DateTime.now();
        await Future.delayed(const Duration(milliseconds: 1000));
      } catch (_) {}

      bool ok = false;
      const int maxRetries = 5;
      for (int attempt = 1; attempt <= maxRetries; attempt++) {
        if (kDebugMode) {
          print('BT connectToDevice: Attempt $attempt/$maxRetries');
        }
        try {
          ok = await PrintBluetoothThermal.connect(macPrinterAddress: macAddress);
          if (ok) {
            // quick verify
            await Future.delayed(const Duration(milliseconds: 400));
            final status = await PrintBluetoothThermal.connectionStatus;
            if (status) break;
            ok = false;
          }
        } catch (e) {
          ok = false;
          if (kDebugMode) {
            print('BT connectToDevice: exception: $e');
          }
        }
        if (!ok && attempt < maxRetries) {
          await Future.delayed(Duration(milliseconds: 800 * attempt));
        }
      }

      if (ok) {
        await _saveCache(mac: macAddress, name: deviceName);
        _lastConnectionStatus = true;
        _lastConnectionCheck = DateTime.now();
        if (kDebugMode) {
          print('BT connectToDevice: Connected and cached');
        }
      }

      return ok;
    } catch (e) {
      if (kDebugMode) {
        print('BT connectToDevice error: $e');
      }
      return false;
    }
  }

  Future<void> _saveCache({required String mac, required String name}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefMac, mac);
      await prefs.setString(_prefName, name);
      _cachedMac = mac;
      _cachedName = name;
    } catch (_) {}
  }

  Future<bool> ensurePermissions() async {
    try {
      if (kDebugMode) {
        print('BT ensurePermissions: Starting permission check...');
      }
      
      // Request Android 12+ runtime permissions
      final scan = await Permission.bluetoothScan.request();
      final connect = await Permission.bluetoothConnect.request();
      final advertise = await Permission.bluetoothAdvertise.request();
      
      if (kDebugMode) {
        print('BT perms scan=${scan.isGranted} connect=${connect.isGranted} advertise=${advertise.isGranted}');
      }
      
      // Check if all required permissions are granted
      bool allGranted = scan.isGranted && connect.isGranted;
      
      if (!allGranted) {
        if (kDebugMode) {
          print('BT ensurePermissions: Not all permissions granted');
        }
        return false;
      }
      
      if (kDebugMode) {
        print('BT ensurePermissions: All permissions granted successfully');
      }
      
      return true;
    } catch (e) {
      if (kDebugMode) {
        print('BT ensurePermissions error: $e');
      }
      return false;
    }
  }

  Future<bool> isConnected() async {
    try { 
      // Check if we have cached connection info and it's recent
      if (_lastConnectionStatus == true && 
          _lastConnectionCheck != null && 
          DateTime.now().difference(_lastConnectionCheck!).inSeconds < 30) {
        if (kDebugMode) {
          print('BT isConnected: Using cached status (true)');
        }
        return true;
      }
      
      // Simple connection status check
      bool status = await PrintBluetoothThermal.connectionStatus;
      
      // Update cache
      _lastConnectionStatus = status;
      _lastConnectionCheck = DateTime.now();
      
      if (kDebugMode) {
        print('BT isConnected: $status');
      }
      return status;
    } catch (e) { 
      if (kDebugMode) {
        print('BT isConnected error: $e');
      }
      // Clear cache on error
      _lastConnectionStatus = false;
      _lastConnectionCheck = DateTime.now();
      return false; 
    }
  }

  Future<bool> autoConnect({String? preferName}) async {
    try {
      bool permissionsOk = await ensurePermissions();
      if (!permissionsOk) {
        if (kDebugMode) {
          print('BT autoConnect: Permissions not granted or Bluetooth not enabled');
        }
        return false;
      }
      if (await PrintBluetoothThermal.connectionStatus) return true;

      await _loadCache();

      if (_cachedMac != null && _cachedMac!.isNotEmpty) {
        final ok = await PrintBluetoothThermal.connect(macPrinterAddress: _cachedMac!);
        if (ok) return true;
      }

      final List<BluetoothInfo> devices = await PrintBluetoothThermal.pairedBluetooths;
      if (devices.isEmpty) {
        // Open Bluetooth settings so user can pair once
        try {
          const intent = AndroidIntent(action: 'android.settings.BLUETOOTH_SETTINGS');
          await intent.launch();
        } catch (_) {}
        return false;
      }
      BluetoothInfo? found;
      // 1) exact preferred name match
      if (preferName != null && preferName.isNotEmpty) {
        found = devices.firstWhere(
          (d) => d.name.trim().toLowerCase() == preferName.trim().toLowerCase(),
          orElse: () => devices.firstWhere(
            (d) => d.name.toLowerCase().contains(preferName.trim().toLowerCase()),
            orElse: () => devices.first,
          ),
        );
      }
      // 2) previously saved name
      found ??= (_cachedName == null)
          ? null
          : devices.firstWhere(
              (d) => d.name.trim().toLowerCase() == _cachedName!.trim().toLowerCase(),
              orElse: () => devices.first,
            );
      // 3) heuristic fallback
      found ??= devices.firstWhere(
        (d) {
          final n = d.name.toLowerCase();
          return n.contains('p58d') || n.contains('p58') || n.contains('58') || n.contains('thermal') || n.contains('printer');
        },
        orElse: () => devices.first,
      );
      // final fallback already provided by orElse above; keep found as-is
      // Plugin uses 'macAdress' (single 'd') field
      _cachedMac = found.macAdress;
      final ok = await PrintBluetoothThermal.connect(macPrinterAddress: _cachedMac!);
      if (kDebugMode) {
        print('BT autoConnect -> ${ok ? 'connected' : 'failed'} ${found.name} ${found.macAdress}');
      }
      if (ok) {
        await _saveCache(mac: found.macAdress, name: found.name);
        // Update connection status cache
        _lastConnectionStatus = true;
        _lastConnectionCheck = DateTime.now();
      }
      return ok;
    } catch (e) {
      if (kDebugMode) {
        print('BT autoConnect error: $e');
      }
      return false;
    }
  }

  /// Get list of paired Bluetooth devices
  Future<List<BluetoothInfo>> getPairedDevices() async {
    try {
      bool permissionsOk = await ensurePermissions();
      if (!permissionsOk) {
        if (kDebugMode) {
          print('BT getPairedDevices: Permissions not granted or Bluetooth not enabled');
        }
        // Signal to caller that Bluetooth is OFF or permissions denied
        throw Exception('bluetooth_disabled_or_permission_denied');
      }
      final List<BluetoothInfo> devices = await PrintBluetoothThermal.pairedBluetooths;
      if (kDebugMode) {
        print('Found ${devices.length} paired devices');
        for (var device in devices) {
          print('Paired: ${device.name} - ${device.macAdress}');
        }
      }
      return devices;
    } catch (e) {
      if (kDebugMode) {
        print('BT getPairedDevices error: $e');
      }
      rethrow;
    }
  }

  /// Scan for available Bluetooth devices (not just paired)
  Future<List<BluetoothInfo>> scanForDevices() async {
    try {
      bool permissionsOk = await ensurePermissions();
      if (!permissionsOk) {
        if (kDebugMode) {
          print('BT scanForDevices: Permissions not granted or Bluetooth not enabled');
        }
        return [];
      }
      
      // Get paired devices first
      final List<BluetoothInfo> pairedDevices = await PrintBluetoothThermal.pairedBluetooths;
      
      if (kDebugMode) {
        print('Scanning for devices...');
        print('Found ${pairedDevices.length} paired devices');
      }
      
      // The print_bluetooth_thermal plugin only supports paired devices
      // This is a limitation of the plugin itself
      return pairedDevices;
    } catch (e) {
      if (kDebugMode) {
        print('BT scanForDevices error: $e');
      }
      return [];
    }
  }

  /// Open Bluetooth settings for pairing new devices
  Future<void> openBluetoothSettings() async {
    try {
      const intent = AndroidIntent(action: 'android.settings.BLUETOOTH_SETTINGS');
      await intent.launch();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to open Bluetooth settings: $e');
      }
    }
  }

  /// Request enabling Bluetooth via system prompt (not full settings)
  Future<void> requestEnableBluetooth() async {
    try {
      const intent = AndroidIntent(action: 'android.bluetooth.adapter.action.REQUEST_ENABLE');
      await intent.launch();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to request enable Bluetooth: $e');
      }
    }
  }

  /// Force refresh connection status (bypass cache)
  Future<bool> forceRefreshConnectionStatus() async {
    try {
      if (kDebugMode) {
        print('BT forceRefreshConnectionStatus: Forcing fresh connection check...');
      }
      
      // Clear cache first
      _lastConnectionStatus = null;
      _lastConnectionCheck = null;
      
      // Get fresh status
      bool status = await PrintBluetoothThermal.connectionStatus;
      
      // Update cache with fresh data
      _lastConnectionStatus = status;
      _lastConnectionCheck = DateTime.now();
      
      if (kDebugMode) {
        print('BT forceRefreshConnectionStatus: Fresh status = $status');
      }
      
      return status;
    } catch (e) {
      if (kDebugMode) {
        print('BT forceRefreshConnectionStatus error: $e');
      }
      _lastConnectionStatus = false;
      _lastConnectionCheck = DateTime.now();
      return false;
    }
  }

  /// Clean up connection and reset state
  Future<void> cleanupConnection() async {
    try {
      if (kDebugMode) {
        print('BT cleanupConnection: Starting cleanup...');
      }
      
      // Disconnect from any current connection
      await PrintBluetoothThermal.disconnect;
      
      // Clear all cached data
      _lastConnectionStatus = false;
      _lastConnectionCheck = DateTime.now();
      _cachedMac = null;
      _cachedName = null;
      
      // Clear shared preferences
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_prefMac);
        await prefs.remove(_prefName);
      } catch (e) {
        if (kDebugMode) {
          print('BT cleanupConnection: Failed to clear preferences: $e');
        }
      }
      
      if (kDebugMode) {
        print('BT cleanupConnection: Cleanup completed');
      }
    } catch (e) {
      if (kDebugMode) {
        print('BT cleanupConnection error: $e');
      }
    }
  }

  /// Reliable print method that always establishes fresh connection
  Future<bool> reliablePrint({
    required String orderNumber,
    required String productId,
    required String customerName,
    String? qrCodeBase64,
  }) async {
    try {
      if (kDebugMode) {
        print('BT ReliablePrint: Starting reliable print job for Order: $orderNumber');
      }

      // Step 1: Ensure permissions
      bool permissionsOk = await ensurePermissions();
      if (!permissionsOk) {
        if (kDebugMode) {
          print('BT ReliablePrint: Permissions not granted');
        }
        return false;
      }

      // Step 2: Force disconnect and cleanup
      try {
        await PrintBluetoothThermal.disconnect;
        if (kDebugMode) {
          print('BT ReliablePrint: Disconnected from any previous connection');
        }
        await Future.delayed(const Duration(milliseconds: 2000));
      } catch (e) {
        if (kDebugMode) {
          print('BT ReliablePrint: No previous connection to disconnect: $e');
        }
      }

      // Step 3: Clear all cached data
      _lastConnectionStatus = false;
      _lastConnectionCheck = DateTime.now();

      // Step 4: Get fresh device list and connect
      await _loadCache();
      final List<BluetoothInfo> devices = await PrintBluetoothThermal.pairedBluetooths;

      if (devices.isEmpty) {
        if (kDebugMode) {
          print('BT ReliablePrint: No paired devices found');
        }
        return false;
      }

      // Step 5: Find and connect to printer
      BluetoothInfo? targetDevice;

      // Try to find preferred device
      if (_cachedName != null) {
        try {
          targetDevice = devices.firstWhere(
            (d) => d.name.trim().toLowerCase() == _cachedName!.trim().toLowerCase(),
          );
        } catch (e) {
          if (kDebugMode) {
            print('BT ReliablePrint: Preferred device not found, using fallback');
          }
        }
      }

      targetDevice ??= devices.firstWhere(
        (d) {
          final n = d.name.toLowerCase();
          return n.contains('p58d') || n.contains('p58') || n.contains('58') ||
                 n.contains('thermal') || n.contains('printer');
        },
        orElse: () => devices.first,
      );

      if (kDebugMode) {
        print('BT ReliablePrint: Connecting to ${targetDevice.name} (${targetDevice.macAdress})');
      }

      // Step 6: Connect with retry logic
      bool connected = false;
      int maxRetries = 3;

      for (int attempt = 1; attempt <= maxRetries; attempt++) {
        if (kDebugMode) {
          print('BT ReliablePrint: Connection attempt $attempt/$maxRetries');
        }

        try {
          connected = await PrintBluetoothThermal.connect(macPrinterAddress: targetDevice.macAdress);

          if (connected) {
            if (kDebugMode) {
              print('BT ReliablePrint: Connected successfully on attempt $attempt');
            }

            // Verify connection
            await Future.delayed(const Duration(milliseconds: 1000));
            final testBytes = [27, 64]; // ESC @ - Initialize printer
            await PrintBluetoothThermal.writeBytes(testBytes);

            if (kDebugMode) {
              print('BT ReliablePrint: Connection verified successfully');
            }
            break;
          } else {
            if (kDebugMode) {
              print('BT ReliablePrint: Connection failed on attempt $attempt');
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print('BT ReliablePrint: Connection exception on attempt $attempt: $e');
          }
          connected = false;
        }

        if (!connected && attempt < maxRetries) {
          await Future.delayed(Duration(milliseconds: 2000 * attempt));
        }
      }

      if (!connected) {
        if (kDebugMode) {
          print('BT ReliablePrint: Failed to connect after $maxRetries attempts');
        }
        return false;
      }

      // Step 7: Save connection info
      await _saveCache(mac: targetDevice.macAdress, name: targetDevice.name);
      _lastConnectionStatus = true;
      _lastConnectionCheck = DateTime.now();

      // Step 8: Print the slip (reuse TSPL path)
      final result = await printOrderLabelTspl(
        orderNumber: orderNumber,
        productId: productId,
        customerName: customerName,
        qrCodeBase64: qrCodeBase64,
      );
      return result;

    } catch (e) {
      if (kDebugMode) {
        print('BT ReliablePrint error: $e');
      }
      return false;
    }
  }

  /// Print QR + basic text using TSPL commands (P58D supports TSPL).
  Future<bool> printOrderLabelTspl({
    required String orderNumber,
    required String productId,
    required String customerName,
    String? qrCodeBase64, // QR code image as base64
    String? pidDisplay,
    bool forceReconnect = false,
  })
  async {
    try {
      if (kDebugMode) {
        print('BT Print: Starting print job for Order: $orderNumber');
      }

      bool connected = false;

      // ALWAYS force fresh connection for reliable printing
      if (kDebugMode) {
        print('BT Print: Forcing fresh connection for reliable printing...');
      }

      // Step 1: Disconnect any existing connection
      try {
        await PrintBluetoothThermal.disconnect;
        if (kDebugMode) {
          print('BT Print: Disconnected from any previous connection');
        }
        // Wait for proper cleanup
        await Future.delayed(const Duration(milliseconds: 1500));
      } catch (e) {
        if (kDebugMode) {
          print('BT Print: No previous connection to disconnect: $e');
        }
      }

      // Step 2: Clear connection cache
      _lastConnectionStatus = false;
      _lastConnectionCheck = DateTime.now();

      // Step 3: Force fresh connection
      connected = await autoConnect(preferName: _cachedName ?? 'P58D-FAAB');
      if (kDebugMode) {
        print('BT Print: Fresh connection result: $connected');
      }

      // Step 4: Verify connection with test command
      if (connected) {
        try {
          await Future.delayed(const Duration(milliseconds: 500));
          final testBytes = [27, 64]; // ESC @ - Initialize printer
          await PrintBluetoothThermal.writeBytes(testBytes);
          if (kDebugMode) {
            print('BT Print: Connection verified with test command');
          }
        } catch (e) {
          if (kDebugMode) {
            print('BT Print: Connection verification failed: $e');
          }
          connected = false;
        }
      }

      if (!connected) {
        if (kDebugMode) {
          print('BT Print: Failed to establish reliable connection');
        }
        return false;
      }

      // ESC/POS: Left text (OrderID/Name/Cust) then right QR image
      final bytes = <int>[];
      bytes.addAll([27, 64]); // Initialize

      // Compose raster image for perfect alignment
      final mono = await _composeLabelRaster(
        orderId: orderNumber,
        pid: (pidDisplay != null && pidDisplay.isNotEmpty) ? pidDisplay : productId,
        qrBase64: qrCodeBase64,
        canvasWidth: 384,     // ~58mm printers
        canvasHeight: 170,    // lock to one 25mm label
        leftPadding: 12,
        topPadding: 8,
        rightPadding: 20,
        bottomPadding: 24,    // more bottom space to avoid clipping
        qrSize: 130,          // large but safe
      );

      if (mono != null) {
        bytes.addAll([27, 97, 0]); // Left alignment for image
        bytes.addAll([29, 118, 48, 0]); // GS v 0 raster
        bytes.addAll([mono.widthBytes, 0]);
        bytes.addAll([mono.height & 0xFF, (mono.height >> 8) & 0xFF]);
        bytes.addAll(mono.data);
      } else {
        // Fallback: values then native QR right-aligned
        bytes.addAll([27, 97, 0]);
        final _pidText = (pidDisplay != null && pidDisplay.isNotEmpty) ? pidDisplay : productId;
        bytes.addAll((orderNumber + '\n' + _pidText + '\n').codeUnits);
        bytes.addAll([27, 97, 2]);
        final qrData = 'ORD:$orderNumber|PID:$productId|C:$customerName';
        bytes.addAll([29, 40, 107, 4, 0, 49, 65, 50, 0]);
        bytes.addAll([29, 40, 107, 3, 0, 49, 67, 2]);
        bytes.addAll([29, 40, 107, 3, 0, 49, 69, 49]);
        final dataBytes = qrData.codeUnits;
        final storeLen = dataBytes.length + 3;
        bytes.addAll([29, 40, 107, storeLen & 0xFF, (storeLen >> 8) & 0xFF, 49, 80, 48]);
        bytes.addAll(dataBytes);
        bytes.addAll([29, 40, 107, 3, 0, 49, 81, 48]);
      }

      final ok = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 12),
        onTimeout: () => false,
      );

      // If print was successful, ensure connection status is cached as connected
      if (ok) {
        _lastConnectionStatus = true;
        _lastConnectionCheck = DateTime.now();

        if (kDebugMode) {
          print('BT Print: Print successful, connection maintained');
        }
      } else {
        // If print failed, clear connection status
        _lastConnectionStatus = false;
        _lastConnectionCheck = DateTime.now();

        if (kDebugMode) {
          print('BT Print: Print failed, connection status cleared');
        }
      }

      return ok;
    } catch (e) {
      if (kDebugMode) {
        print('BT Print: Error occurred: $e');
      }
      return false;
    }
  }
  /// Convert QR string into raster bytes (ESC/POS image print)
  Future<List<int>> _qrToRasterBytes(String qrData, {int size = 250}) async {
    // Generate QR image
    final qrPainter = QrPainter(
      data: qrData,
      version: QrVersions.auto,
      gapless: true,
    );

    final picData = await qrPainter.toImageData(size as double);
    final qrBytes = picData!.buffer.asUint8List();
    final image = img.decodeImage(qrBytes)!;

    final bytes = <int>[];

    // Reset printer
    bytes.addAll([27, 64]);

    // Thoda upar se space (3 lines niche)
    bytes.addAll([27, 100, 3]);

    // Align RIGHT (0=left, 1=center, 2=right)
    bytes.addAll([27, 97, 2]);

    final width = (image.width + 7) ~/ 8;
    final height = image.height;

    // GS v 0 command: raster bit image
    bytes.addAll([
      29, 118, 48, 0,
      width & 0xFF, (width >> 8) & 0xFF,
      height & 0xFF, (height >> 8) & 0xFF,
    ]);

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width * 8; x += 8) {
        int byte = 0;
        for (int b = 0; b < 8; b++) {
          int xx = x + b;
          if (xx < image.width) {
            final pixel = image.getPixel(xx, y);
            final luma = img.getLuminance(pixel);
            if (luma < 128) {
              byte |= (1 << (7 - b));
            }
          }
        }
        bytes.add(byte);
      }
    }

    // QR ke niche thoda space
    bytes.addAll([27, 100, 3]);

    return bytes;
  }


  Future<bool> printOrderLabelEscPos({
    required String orderNumber,
    required String productId,
    required String customerName,
    bool forceReconnect = false,
  }) async
  {
    try {
      if (kDebugMode) {
        print('BT Print ESC/POS: Starting raster print job for Order: $orderNumber');
      }

      bool connected = false;

      if (forceReconnect) {
        connected = await autoConnect(preferName: _cachedName ?? 'P58D-FAAB');
      } else {
        connected = await isConnected();
        if (!connected) {
          connected = await autoConnect(preferName: _cachedName ?? 'P58D-FAAB');
          if (connected) {
            await Future.delayed(const Duration(milliseconds: 500));
            connected = await isConnected();
          }
        }
      }

      if (!connected) {
        if (kDebugMode) print('BT Print ESC/POS: Failed to connect');
        return false;
      }

      // QR data banaya
      final qrData = 'ORD:$orderNumber|PID:$productId|C:$customerName';

      // Raster QR bana ke bytes nikale
      final bytes = await _qrToRasterBytes(qrData, size: 300); // 300px -> big QR

      if (kDebugMode) {
        print('BT Print ESC/POS: Sending ${bytes.length} bytes to printer');
      }

      final ok = await PrintBluetoothThermal.writeBytes(bytes).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          if (kDebugMode) print('BT Print ESC/POS: Timeout');
          return false;
        },
      );

      if (ok) {
        _lastConnectionStatus = true;
        _lastConnectionCheck = DateTime.now();
      } else {
        _lastConnectionStatus = false;
        _lastConnectionCheck = DateTime.now();
      }

      return ok;
    } catch (e) {
      if (kDebugMode) {
        print('BT Print ESC/POS: Error: $e');
      }
      return false;
    }
  }

}

// Helper: convert base64 PNG QR to 1-bit raster for ESC/POS GS v 0
class _MonoBitmap {
  _MonoBitmap({required this.data, required this.widthBytes, required this.height});
  final Uint8List data;
  final int widthBytes; // width in bytes (pixels/8)
  final int height;     // height in pixels
}

Future<_MonoBitmap?> _qrBase64ToMonochromeRaster(String base64Png, {int target = 120}) async {
  try {
    final bytes = base64Decode(base64Png);
    final codec = await ui.instantiateImageCodec(bytes, targetWidth: target, targetHeight: target);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    final bd = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (bd == null) return null;
    final rgba = bd.buffer.asUint8List();
    final width = image.width;
    final height = image.height;
    final widthBytes = ((width + 7) ~/ 8);
    final out = Uint8List(widthBytes * height);
    int oi = 0;
    for (int y = 0; y < height; y++) {
      int byte = 0;
      int bit = 0;
      for (int x = 0; x < width; x++) {
        final idx = (y * width + x) * 4;
        final r = rgba[idx];
        final g = rgba[idx + 1];
        final b = rgba[idx + 2];
        final a = rgba[idx + 3];
        final gray = ((r * 0.299) + (g * 0.587) + (b * 0.114)) * (a / 255.0);
        final isBlack = gray < 128;
        byte = (byte << 1) | (isBlack ? 1 : 0);
        bit++;
        if (bit == 8) {
          out[oi++] = byte;
          byte = 0;
          bit = 0;
        }
      }
      if (bit > 0) {
        byte <<= (8 - bit);
        out[oi++] = byte;
      }
    }
    return _MonoBitmap(data: out, widthBytes: widthBytes, height: height);
  } catch (e) {
    if (kDebugMode) {
      print('QR raster convert error: $e');
    }
    return null;
  }
}

// Compose left text + right QR into a single monochrome raster
Future<_MonoBitmap?> _composeLabelRaster({
  required String orderId,
  required String pid,
  required String? qrBase64,
  required int canvasWidth,
  required int canvasHeight,
  required int leftPadding,
  required int topPadding,
  int rightPadding = 0,
  int bottomPadding = 0,
  required int qrSize,
}) async {
  // touch reference to avoid linter complaining about unused helper when not taken
  if (false) { await _qrBase64ToMonochromeRaster('', target: 1); }
  try {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final bg = ui.Paint()..color = const ui.Color(0xFFFFFFFF);
    canvas.drawRect(ui.Rect.fromLTWH(0, 0, canvasWidth.toDouble(), canvasHeight.toDouble()), bg);

    final textColor = const ui.Color(0xFF000000);
    double textWidth = (canvasWidth - qrSize - leftPadding * 3).toDouble();

    // OrderID line (bold-ish by drawing twice)
    final p1 = ui.ParagraphBuilder(ui.ParagraphStyle(fontSize: 20, maxLines: 1))
      ..pushStyle(ui.TextStyle(color: textColor))
      ..addText(orderId);
    final para1 = p1.build()..layout(ui.ParagraphConstraints(width: textWidth));
    final p1x = leftPadding.toDouble();
    final p1y = topPadding.toDouble();
    canvas.drawParagraph(para1, ui.Offset(p1x, p1y));
    canvas.drawParagraph(para1, ui.Offset(p1x + 0.5, p1y));

    // PID line (below order id)
    final p2 = ui.ParagraphBuilder(ui.ParagraphStyle(fontSize: 20, maxLines: 1))
      ..pushStyle(ui.TextStyle(color: textColor))
      ..addText(pid);
    final para2 = p2.build()..layout(ui.ParagraphConstraints(width: textWidth));
    final p2x = leftPadding.toDouble();
    final p2y = topPadding + para1.height + 6;
    canvas.drawParagraph(para2, ui.Offset(p2x, p2y));
    canvas.drawParagraph(para2, ui.Offset(p2x + 0.5, p2y));

    // QR on right
    if (qrBase64 != null && qrBase64.isNotEmpty) {
      final bytes = base64Decode(qrBase64);
      final codec = await ui.instantiateImageCodec(bytes, targetWidth: qrSize, targetHeight: qrSize);
      final frame = await codec.getNextFrame();
      final img = frame.image;
      final src = ui.Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble());
      final maxQrW = canvasWidth - leftPadding - rightPadding;
      final maxQrH = canvasHeight - topPadding - bottomPadding;
      final effective = qrSize.clamp(10, maxQrW < maxQrH ? maxQrW : maxQrH);
      final dst = ui.Rect.fromLTWH(
        (canvasWidth - effective - rightPadding).toDouble(),
        topPadding.toDouble(),
        effective.toDouble(),
        effective.toDouble(),
      );
      canvas.drawImageRect(img, src, dst, ui.Paint());
    }

    final picture = recorder.endRecording();
    final outImg = await picture.toImage(canvasWidth, canvasHeight);
    final bd = await outImg.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (bd == null) return null;

    final rgba = bd.buffer.asUint8List();
    final widthBytes = ((canvasWidth + 7) ~/ 8);
    final out = Uint8List(widthBytes * canvasHeight);

    int oi = 0; int byte = 0; int bit = 0;
    for (int y = 0; y < canvasHeight; y++) {
      byte = 0; bit = 0;
      for (int x = 0; x < canvasWidth; x++) {
        final idx = (y * canvasWidth + x) * 4;
        final r = rgba[idx];
        final g = rgba[idx + 1];
        final b = rgba[idx + 2];
        final a = rgba[idx + 3];
        final gray = ((r * 0.299) + (g * 0.587) + (b * 0.114)) * (a / 255.0);
        final isBlack = gray < 140;
        byte = (byte << 1) | (isBlack ? 1 : 0);
        bit++;
        if (bit == 8) { out[oi++] = byte; byte = 0; bit = 0; }
      }
      if (bit > 0) { byte <<= (8 - bit); out[oi++] = byte; }
    }

    return _MonoBitmap(data: out, widthBytes: widthBytes, height: canvasHeight);
  } catch (e) {
    if (kDebugMode) print('compose raster error: $e');
    return null;
  }
}
