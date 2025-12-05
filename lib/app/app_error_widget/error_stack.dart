import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/app/app_error_widget/error_stack_widget.dart/error_debug_.dart';
import 'package:lovoj/app/app_error_widget/error_stack_widget.dart/error_release.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ErrorStackLogLevel {
  minimal,
  verbose,
}

class ErrorStack {
  static const String storageKey = 'error_stack';
  final SharedPreferencesAsync storage = SharedPreferencesAsync();
  String initialRoute = "/";
  String themeMode = "light";
  ErrorStack._privateConstructor();

  static final ErrorStack instance = ErrorStack._privateConstructor();

  static init({
    ErrorStackLogLevel level = ErrorStackLogLevel.verbose,
    String initialRoute = "/",
    Widget Function(FlutterErrorDetails errorDetails)? errorWidget,
    bool forceDebugWidget = false,
  }) async {
    ErrorStack.instance.initialRoute = initialRoute;
    ErrorStack.instance.themeMode =
        await ErrorStack.instance.storage.getString('${ErrorStack.storageKey}_theme_mode') ?? 'light';
    ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
      if (kReleaseMode && !forceDebugWidget) {
        if (errorWidget != null) {
          return errorWidget(errorDetails);
        }
        return ErrorStackReleaseWidget(errorDetails: errorDetails);
      }
      return ErrorStackDebugWidget(errorDetails: errorDetails);
    };
    FlutterError.onError = (FlutterErrorDetails details) {
      String stack = details.stack.toString();
      RegExp regExp = RegExp(r'(\(package:[A-z/.:0-9]+\))');
      RegExp webRegExp = RegExp(r'packages/[A-z_]+(/([A-z/.:0-9]+)\s[0-9:]+)');

      Iterable<RegExpMatch> regMatches = regExp.allMatches(stack);

      String? className = '';
      if (regMatches.isNotEmpty) {
        className = regMatches.first.group(0);
      }

      if (className == null || className.isEmpty) {
        Iterable<RegExpMatch> webRegMatches = webRegExp.allMatches(stack);
        if (webRegMatches.isNotEmpty) {
          className = webRegMatches.first.group(0);
        }
      }

      if (kDebugMode) {
        print('𖢥 == Error Details == 𖢥');
        String exceptionAsString = details.exceptionAsString();
        if (exceptionAsString.isNotEmpty) {
          print(exceptionAsString);
        }

        if ((className ?? "").isNotEmpty) {
          print('File: $className');
        }
        String exception = "${details.exceptionAsString()} flutter";
        String encodedQuery = Uri.encodeQueryComponent(exception);
        print('Google: (https://www.google.com/search?q=$encodedQuery)');
        if (level == ErrorStackLogLevel.verbose) {
          print("Stack: $stack");
        }
      }
      return;
    };
  }
}
