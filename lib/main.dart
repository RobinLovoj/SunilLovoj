import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:lovoj/analytics/my_firebase_analytics.dart';
import 'package:lovoj/app/app_error_widget/error_stack.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/one_signal/one_signal_init.dart';
import 'package:lovoj/app/service_locator/service_locator.dart' as di;
import 'package:lovoj/bloc_obserber/bloc_obserber.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:path_provider/path_provider.dart';

import 'firebase_push_notification/default_firebase_options.dart';
import 'root/root_presentation/root_page.dart';

Future<void> main() async {
  Bloc.observer = const SimpleBlocObserver();

  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory((await getTemporaryDirectory()).path),
    );

    await _initializeNotifications();
    await initializeFirebase();
    await initializeServices();

    await ScreenUtil.ensureScreenSize();

    _setSystemChrome();
    addErrorWidget();

    await Future.wait([
      initializeOneSignal(),
      initializeLocalization(),
    ]);

// Non-async exceptions
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    // Async exceptions
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true, printDetails: true);
      return true;
    };

    

    runAppWithLocalization();
  }, (error, stack) {
    handleError(error, stack);
  });
}

Future<void> _initializeNotifications() async {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  final InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: DarwinInitializationSettings(),
    // add iOS, macOS, Linux settings here if needed
  );

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
  );
}

Future<void> initializeFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).catchError((e) {
    debugPrint("Error Initializing Firebase --> $e");
    return Firebase.app();
  }).whenComplete(() => debugPrint("Default FireBase App ---> ${Firebase.app().name}"));
}

Future<void> initializeServices() async {
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await di.homeServiceLocator();
}

Future<void> initializeOneSignal() async {
  await OneSignalNoti().initPlatformState();
  FirebaseAnalyticsServices.firebaseAnalytics.setAnalyticsCollectionEnabled(true);
}

Future<void> initializeLocalization() async {
  await EasyLocalization.ensureInitialized();
}

void runAppWithLocalization() {
  runApp(KeyedSubtree(
    key: Key('lovoj_b2b'),
    child: EasyLocalization(
      supportedLocales: app_localization.supportedlocals,
      fallbackLocale: app_localization.fallBackLocale,
      saveLocale: true,
      path: app_localization.localePath,
      child: RootPage(
      ),
    ),
  ));
}

void handleError(Object error, StackTrace stack) {
  FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
}

Future<void> _setSystemChrome() async {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
}

Future<void> addErrorWidget() async {
  await ErrorStack.init(
    initialRoute: AppRouteName.defaultRoute,
    level: ErrorStackLogLevel.minimal,
  );
}
