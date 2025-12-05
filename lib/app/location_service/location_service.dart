// import 'dart:convert';
// import 'dart:io';

// import 'package:fl_location/fl_location.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_foreground_task/flutter_foreground_task.dart';

// import 'location_service_handler.dart';

// typedef LocationChanged = void Function(Location location);

// class LocationService {
//   LocationService._();

//   static final LocationService instance = LocationService._();

//   // ------------- Service API -------------
//   Future<void> _requestPlatformPermissions() async {
//     final NotificationPermission notificationPermission = await FlutterForegroundTask.checkNotificationPermission();
//     if (notificationPermission != NotificationPermission.granted) {
//       await FlutterForegroundTask.requestNotificationPermission();
//     }

//     if (Platform.isAndroid) {
//       if (!await FlutterForegroundTask.isIgnoringBatteryOptimizations) {
//         await FlutterForegroundTask.requestIgnoreBatteryOptimization();
//       }
//     }
//   }

//   Future<void> _requestLocationPermission() async {
//     if (!await FlLocation.isLocationServicesEnabled) {
//       throw Exception('Location services is disabled.');
//     }

//     LocationPermission permission = await FlLocation.checkLocationPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await FlLocation.requestLocationPermission();
//     }

//     if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
//       throw Exception('Location permission has been ${permission.name}.');
//     }
//     if (Platform.isAndroid && permission == LocationPermission.whileInUse) {
//       permission = await FlLocation.requestLocationPermission();
//       if (permission != LocationPermission.always) {
//         throw Exception('To start location service, you must always grant location permission.');
//       }
//     }
//   }

//   void init() {
//     FlutterForegroundTask.initCommunicationPort();
//     FlutterForegroundTask.addTaskDataCallback(_onReceiveTaskData);
//     FlutterForegroundTask.init(
//       androidNotificationOptions: AndroidNotificationOptions(
//         channelId: 'location_service',
//         channelName: 'Location Service',
//         onlyAlertOnce: true,
//         priority: NotificationPriority.MIN,
//         channelImportance: NotificationChannelImportance.MIN,
//       ),
//       iosNotificationOptions: const IOSNotificationOptions(
//         showNotification: false,
//         playSound: false,
//       ),
//       foregroundTaskOptions: ForegroundTaskOptions(
//         eventAction: ForegroundTaskEventAction.nothing(),
//         autoRunOnBoot: false,
//         autoRunOnMyPackageReplaced: true,
//         allowWakeLock: true,
//         allowWifiLock: true,
//       ),
//     );
//   }

//   Future<void> start(Function onStart) async {
//     await _requestPlatformPermissions();
//     await _requestLocationPermission();

//     final ServiceRequestResult result = await FlutterForegroundTask.startService(
//       serviceId: 200,
//       notificationTitle: 'Fetching Location',
//       notificationText: '',
//       notificationIcon: NotificationIcon(
//         metaDataName: 'notification_icon',
//         backgroundColor: Colors.black,
//       ),
//       notificationInitialRoute: '/',
//       callback: startLocationService,
//     );
//     onStart();

//     if (result is ServiceRequestFailure) {
//       throw result.error;
//     }
//   }

//   Future<void> stop() async {
//     final ServiceRequestResult result = await FlutterForegroundTask.stopService();

//     if (result is ServiceRequestFailure) {
//       throw result.error;
//     }
//   }

//   Future<bool> get isRunningService => FlutterForegroundTask.isRunningService;

//   // ------------- Service callback -------------
//   final List<LocationChanged> _callbacks = [];

//   void _onReceiveTaskData(Object data) {
//     if (data is! String) {
//       return;
//     }

//     final Map<String, dynamic> locationJson = jsonDecode(data);
//     final Location location = Location.fromJson(locationJson);
//     for (final LocationChanged callback in _callbacks.toList()) {
//       callback(location);
//     }
//   }

//   void addLocationChangedCallback(LocationChanged callback) {
//     if (!_callbacks.contains(callback)) {
//       _callbacks.add(callback);
//     }
//   }

//   void removeLocationChangedCallback(LocationChanged callback) {
//     _callbacks.remove(callback);
//   }
// }

// class LocationServiceLifeObserver extends WidgetsBindingObserver {
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     debugPrint("AppLication State $state");
//     if (state == AppLifecycleState.detached) {
//       LocationService.instance.stop();
//     }
//     super.didChangeAppLifecycleState(state);
//   }
// }
