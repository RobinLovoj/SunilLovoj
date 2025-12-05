import 'dart:io';

import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/event/auth_bloc_event.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

ValueNotifier<String?> deep_history = ValueNotifier(null);
ValueNotifier<String?> route_history = ValueNotifier(null);

class AppsFlyerLink {
  late AppsflyerSdk _appsflyerSdk;

  void start() async {
    // Set iOS App ID if the platform is iOS
    String appId = Platform.isIOS ? '6475346784' : '';

    // SDK Options
    final AppsFlyerOptions options = AppsFlyerOptions(
      afDevKey: 'LdDfu5ferRuJ5F6REvZTYd',
      appId: appId, // iOS app ID, null for Android
      showDebug: kDebugMode,
      timeToWaitForATTUserAuthorization: 50,
      manualStart: true,
    );

    _appsflyerSdk = AppsflyerSdk(options);

    // Initialize AppsFlyer SDK
    try {
      await _appsflyerSdk.initSdk(
        registerConversionDataCallback: true,
        registerOnAppOpenAttributionCallback: true,
        registerOnDeepLinkingCallback: true,
      );
    } catch (e) {
      debugPrint("Error initializing AppsFlyer SDK: $e");
      return; // Stop if initialization fails
    }

    // Conversion data callback
    _appsflyerSdk.onInstallConversionData((res) {
      debugPrint("onInstallConversionData res: $res");
    });

    // AppOpen data callback
    _appsflyerSdk.onAppOpenAttribution((res) {
      debugPrint("onAppOpenAttribution res: $res");
    });

    // Stop Data Collection (optional configurations)
    if (Platform.isAndroid) {
      _appsflyerSdk.setCollectIMEI(false);
      _appsflyerSdk.setCollectAndroidId(false);
    } else if (Platform.isIOS) {
      _appsflyerSdk.disableSKAdNetwork(true);
    }

    _appsflyerSdk.setDisableAdvertisingIdentifiers(true);

    // Start the SDK after initialization
    _appsflyerSdk.startSDK(
      onSuccess: () {
        debugPrint("AppsFlyer SDK initialized successfully.");
      },
      onError: (int errorCode, String errorMessage) {
        debugPrint("Error initializing AppsFlyer SDK: Code $errorCode - $errorMessage");
      },
    );

    // Perform deep linking for Android
    if (Platform.isAndroid) {
      _appsflyerSdk.performOnDeepLinking();
    }

    // Listen for deep linking events
    linkReceived();
  }

  void linkReceived() {
    // Deep linking callback
    _appsflyerSdk.onDeepLinking((DeepLinkResult dp) async {
      switch (dp.status) {
        case Status.FOUND:
          String? token = await SecureStorage().readSecureData(key: StorageKey.TOKEN);

          BuildContext? context = sl<NavigationService>().navigatorKey.currentContext;
          String path = dp.toJson()['deepLink']['deffer'].toString();
          if (token != null && context != null) {
            final userType = await SecureStorage().readSecureData(key: StorageKey.USER_TYPE) ?? 'admin';
            BlocProvider.of<AuthBlocBloc>(context)
                .add(UserSessionEvent(context: context, token: token, userType: userType));
            context.read<GlobalDataCubit>().update(token: token);
            if (route_history.value == '/') {
              context.go('${AppRouteName.homeRouteName}/Designer');
            }
            if (path.startsWith('VSTR')) {
              context.push("${AppRouteName.visitStoreRouteName}?id=${path.replaceAll('VSTR', "")}");
            } else if (path.startsWith('SPPR')) {
              String pId = path.replaceAll('SPPR', '');
              String dashNumber = dp.toJson()['deepLink']['dN'];
              String storeNumber = dp.toJson()['deepLink']['sN'];

              context.push(
                  '${AppRouteName.shopProductRoute}?dashNumber=${dashNumber}&storeNumber=${storeNumber}&id=${pId}');
            }
          } else {
            debugPrint("No User Found");
            deep_history.value = dp.toJson()['deepLink']['link'].toString();
            deep_history.notifyListeners();
          }

          debugPrint("Deep link value: ${dp.toJson()['deepLink']}");

          break;
        case Status.NOT_FOUND:
          debugPrint("Deep link not found");
          break;
        case Status.ERROR:
          debugPrint("Deep link error: ${dp.error} deeplink:${dp.toJson()}");
          break;
        case Status.PARSE_ERROR:
          debugPrint("Deep link parsing error");
          break;
      }
    });
  }

  Future<void> shareWithImage(String imageUrl, String title, String message) async {
    Dio dio = Dio();
    try {
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/model_image_${DateTime.now().microsecondsSinceEpoch}.png';
      await dio.download(
        imageUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            debugPrint("Downloading: ${(received / total * 100).toStringAsFixed(0)}%");
          }
        },
      );
      Share.shareXFiles([XFile(filePath)], subject: title, text: message);
    } catch (e) {
      Share.share('$title $message');
      debugPrint("Network image error $e");
    }
  }

  void createShareLink(String suffixPath,
      {String shareMessage = '', String shareSubject = 'Check this out', String? imageUrl}) {
    String link = (suffixPath.startsWith("/"))
        ? "${AppConstData.DYNAMIC_LINK_URI}${suffixPath}"
        : "${AppConstData.DYNAMIC_LINK_URI}/$suffixPath";

    if (shareMessage.isNotEmpty) {
      if (imageUrl != null && imageUrl.startsWith(RegExp(r'http(s)?://'))) {
        shareWithImage(imageUrl, shareSubject, "$shareMessage $link");
      } else {
        Share.share("$shareMessage $link", subject: shareSubject);
      }
    } else {
      if (imageUrl != null && imageUrl.startsWith(RegExp(r'http(s)?://'))) {
        shareWithImage(imageUrl, shareSubject, link);
      } else {
        Share.shareUri(Uri.parse(link));
      }
    }
  }
}
