import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:flutter/foundation.dart';
import 'package:lovoj/app/data_constant/app_path_provider.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/root/root_infrastructure/log_interceptor/pretty_log_interceptor.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_routes/app_routes.dart';
import 'package:flutter/widgets.dart';

class DioClient<T> {
  final String baseUrl;
  final PrettyLogInterceptor? logInterceptor;

  Dio dio = Dio();
  String? token;

  DioClient(
    this.baseUrl,
    Dio? dioC, {
    this.logInterceptor,
  }) {
    dio = dioC ?? Dio();

    dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(milliseconds: 30000),
      receiveTimeout: Duration(milliseconds: 30000),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      validateStatus: (status) {
        if (status == null) {
          return false;
        }
        if (status >= 200 && status < 400) {
          return true;
        } else {
          return false;
        }
      },
    );
    if (kDebugMode) {
      dio.interceptors.add(logInterceptor!);
    }
    bool _logoutInProgress = false;
    dio.interceptors.add(
      DioCacheInterceptor(
        options: CacheOptions(
          store: HiveCacheStore(AppPathProvider.path, hiveBoxName: 'lovoj_partner'),
          policy: CachePolicy.refreshForceCache,
          hitCacheOnErrorExcept: [401, 404, 403, 409, 400, 500],
          maxStale: Duration(
            days: AppConstData.CACHE_PERIODE,
          ),
          priority: CachePriority.high,
          allowPostMethod: false,
        ),
      ),
    );

    // Global error interceptor: logout on 401 Unauthorized (but NOT for login/signup requests)
    dio.interceptors.add(InterceptorsWrapper(onError: (DioException e, handler) async {
      final status = e.response?.statusCode ?? 0;
      final requestPath = e.requestOptions.path.toLowerCase();
      
      // Don't trigger logout for login/signup endpoints - these are expected to return 401 on wrong credentials
      final isLoginOrSignupRequest = requestPath.contains('/auth/login') || 
                                     requestPath.contains('/auth/login-otp') ||
                                     requestPath.contains('/auth/createStore') ||
                                     requestPath.contains('/auth/checkemail');
      
      if (status == 401 && !_logoutInProgress && !isLoginOrSignupRequest) {
        print("logout logic here.......");
        _logoutInProgress = true;
        try {
          await SecureStorage().deleteSecureData(StorageKey.TOKEN);
          await SecureStorage().deleteSecureData(StorageKey.USER_TYPE);
          await SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
          await SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
          // Prefer global router to avoid deactivated context issues
          void _navigate() {
            try {
              AppRoutes.router.go(AppRouteName.loginRouteName);
            } catch (_) {
              final nav = sl<NavigationService>().navigatorKey;
              final ctx = nav.currentContext;
              if (ctx != null && ctx.mounted) {
                ctx.go(AppRouteName.loginRouteName);
              } else {
                nav.currentState?.pushNamedAndRemoveUntil(AppRouteName.loginRouteName, (route) => false);
              }
            }
          }
          // Ensure navigation happens on the UI thread after the current frame
          Future.microtask(() => _navigate());
          WidgetsBinding.instance.addPostFrameCallback((_) => _navigate());
        } catch (_) {}
      }
      return handler.next(e);
    }));

    // to avoid certificate error
    // (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate = (HttpClient client) {
    //   client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
    //   return client;
    // };
  }

  Future<Response?> downloadData(String url, String savePath) async {
    try {
      final response = await dio.get<List<int>>(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) => (status ?? 0) < 500,
        ),
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = (received / total * 100).toStringAsFixed(0);
            debugPrint("Download progress: $progress%");
          }
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final file = File(savePath);
        final parentDir = file.parent;
        if (!await parentDir.exists()) {
          await parentDir.create(recursive: true);
        }

        await file.writeAsBytes(response.data!, flush: true);
        debugPrint("Download complete. File saved to: $savePath");
        return response;
      } else {
        debugPrint("Download failed. Status code: ${response.statusCode}");
        return null;
      }
    } catch (e, stackTrace) {
      debugPrint("Download error: $e");
      debugPrint("Stack trace: $stackTrace");
      return null;
    }
  }

  Future<Response> request(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? method,
    CancelToken? cancelToken,
    Object? bodyData,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await dio.request(
        uri,
        queryParameters: queryParameters,
        options: options ??
            Options(
              method: method,
            ),
        data: bodyData,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      debugPrint('===============${e.toString()}');
      throw e;
    }
  }

  Future<Response> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    dynamic data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        data: data,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      debugPrint('===============${e.toString()}');
      throw e;
    }
  }

  Future<Response> post(
    String uri, {
    bodyData,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await dio.post(
        uri,
        data: bodyData,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      debugPrint('===============${e.toString()}');
      throw e;
    }
  }

  Future<dynamic> patch(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await dio.patch(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on FormatException catch (_) {
      throw const FormatException('Unable to process the data');
    } on Exception catch (e) {
      debugPrint('Patch Error $e');
      rethrow;
    }
  }

  Future<Response> put(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      debugPrint('===============${e.toString()}');
      throw e;
    }
  }

  Future<Response> delete(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      var response = await dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      debugPrint('===============${e.toString()}');
      throw e;
    }
  }
}
