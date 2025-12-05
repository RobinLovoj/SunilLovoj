import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class GeoLocationInstance {
  ValueNotifier<Position?> location = ValueNotifier<Position?>(null);

  void _showPermissionPopup(
    BuildContext context, {
    String? title,
    String? message,
    bool isSettings = false,
    VoidCallback? onOkPressed,
  }) {
    showCupertinoDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: Text(title ?? 'Location Permission'),
        content: Text(message ?? 'Please allow access to Location services'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () async {
              Navigator.of(context).pop();
              if (isSettings) {
                await (isSettings ? Geolocator.openLocationSettings() : Geolocator.openAppSettings());
              }
              onOkPressed?.call();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  double getDistanceBetween(double startLatitude, double startLongitude, double endLatitude, double endLongitude) {
    return Geolocator.distanceBetween(startLatitude, startLongitude, endLatitude, endLongitude);
  }

  double getBearingBetween(double startLatitude, double startLongitude, double endLatitude, double endLongitude) {
    return Geolocator.bearingBetween(startLatitude, startLongitude, endLatitude, endLongitude);
  }

  Future<bool> _checkAndRequestPermissions(BuildContext context) async {
    // Check if location services are enabled
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showPermissionPopup(
        context,
        message: 'Please enable Location Services for this feature',
        isSettings: true,
      );
      return false;
    }

    // Check location permission
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.deniedForever) {
      _showPermissionPopup(
        context,
        message: 'Location permissions are permanently denied. Please enable them in app settings.',
        isSettings: true,
      );
      return false;
    }

    if (permission == LocationPermission.denied) {
      // Request permission first time
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showPermissionPopup(
          context,
          message: 'Location permission is required for this feature',
        );
        return false;
      }
    }

    // For Android, request battery optimization exemption
    if (Platform.isAndroid) {
      final batteryStatus = await Permission.ignoreBatteryOptimizations.status;
      if (!batteryStatus.isGranted) {
        final result = await Permission.ignoreBatteryOptimizations.request();
        if (result.isDenied) {
          _showPermissionPopup(
            context,
            title: "Battery Optimization",
            message: 'Exclude this app from battery optimization for accurate location tracking',
            isSettings: true,
          );
          return false;
        }
      }
    }

    // Request always permission if we don't have it yet
    if (permission != LocationPermission.always) {
      final alwaysStatus = await Permission.locationAlways.request();
      if (!alwaysStatus.isGranted) {
        _showPermissionPopup(
          context,
          message: 'Background location access is recommended for best experience',
        );
        // We'll continue even if this is denied, as whileInUse might be sufficient
      }
    }

    return true;
  }

  Future<Stream<Position>> getPositionStream(BuildContext context, {LocationSettings? locationSettings}) async {
    final hasPermission = await _checkAndRequestPermissions(context);
    if (!hasPermission) {
      return const Stream.empty();
    }

    return Geolocator.getPositionStream(locationSettings: locationSettings);
  }

  Future<Position?> getCurrentPosition(
    BuildContext context, {
    LocationAccuracy desiredAccuracy = LocationAccuracy.best,
    bool forceAndroidLocationManager = false,
    Duration? timeLimit,
  }) async {
    try {
      final hasPermission = await _checkAndRequestPermissions(context);
      if (!hasPermission) {
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: desiredAccuracy,
          distanceFilter: 100,
          timeLimit: timeLimit,
        ),
      );
      location.value = position;
      return position;
    } on TimeoutException {
      debugPrint("Location request timed out");
      return null;
    } catch (e) {
      debugPrint("Error getting current location: ${e.toString().replaceAll("Exception: ", "")}");
      return null;
    }
  }
}
