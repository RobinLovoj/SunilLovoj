import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';

class LoggingInterceptor extends InterceptorsWrapper {
  int maxCharactersPerLine = 200;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
    
      print("--> ${options.method} ${options.path}");
      print("Headers: ${options.headers.toString()}");
      print("<-- END HTTP");
    }
    return super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (response.data == "Route not found") {
      ReusableSnackbar(
              message: "${response.requestOptions.method} ${response.requestOptions.path} Route Not Found",
              isError: true,
              isDefault: false,
              snackBarDuration: Duration(seconds: 10))
          .showSnackMessage();
      return super.onResponse(
          Response(
              requestOptions: response.requestOptions,
              data: "${response.requestOptions.method} ${response.requestOptions.path} Route not Found",
              statusCode: 404),
          handler);
    }
    if (kDebugMode) {
      print("<-- ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}");
    }
    String responseAsString = response.data.toString();

    if (responseAsString.length > maxCharactersPerLine) {
      int iterations = (responseAsString.length / maxCharactersPerLine).floor();
      for (int i = 0; i <= iterations; i++) {
        int endingIndex = i * maxCharactersPerLine + maxCharactersPerLine;
        if (endingIndex > responseAsString.length) {
          endingIndex = responseAsString.length;
        }

        // To Log Response Data as String
        if (kDebugMode) {
          print(responseAsString.substring(i * maxCharactersPerLine, endingIndex));
        }
      }
    } else {
      if (kDebugMode) {
        print(response.data);
      }
    }

    if (kDebugMode) {
      print("<-- END HTTP");
    }

    return super.onResponse(response, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      print("ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}");
    }
    return super.onError(err, handler);
  }
}
