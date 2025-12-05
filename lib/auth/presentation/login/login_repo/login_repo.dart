import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/app/use_geolocation/use_geo_location.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/presentation/otp/model/resend_otp_model.dart';
import 'package:lovoj/category_selection/model/category_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/worker/login/event/worker_login_event.dart';

class LoginRepo {
  DioClient dioClient;
  LoginRepo({
    required this.dioClient,
  });

  

  Future<ApiResult<LoginModel?>?>? login({
    required String email,
    required String password,
    required String role,
    required BuildContext context,
    required String deviceToken,
    required String storeType,
  }) async {
    try {
       Position? position = await GeoLocationInstance().getCurrentPosition(context);
      //  Position position = await _getCurrentLocation();
    String lat = position!=null ? position.latitude.toString(): '';
    String long =position!=null ? position.longitude.toString() :'';
      final response = await dioClient.post(
        role == 'stylish' ? ApiUrls.stylistLogin : ApiUrls.loginUrl,
        bodyData: role == 'stylish'
            ? {
                'email': email,
                'password': password,
                'role': role,
                'deviceToken': deviceToken,
                'lat': lat,    
                'long': long,
              }
            : {
                'email': email,
                'password': password,
                'role': role,
                'deviceToken': deviceToken,
                'storeType': storeType,
                 'lat': lat,    
                'long': long,
              },
      );

      final loginModel = LoginModel.fromJson(response.data);

      if (loginModel.success ?? false) {
        context.read<GlobalDataCubit>().update(
            loginModel: loginModel,
            userName: loginModel.user?.name ?? loginModel.worker?.name,
            token: loginModel.token,
            userId: loginModel.user?.id ?? loginModel.worker?.id,
            storeNumber: loginModel.user?.storeNumber ?? '');

        dioClient.token = loginModel.token;
        dioClient.dio.options.headers = {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer ${loginModel.token}',
        };
        await SecureStorage().writeSecureData(key: StorageKey.TOKEN, value: loginModel.token!);
        await SecureStorage()
            .writeSecureData(key: StorageKey.USER_TYPE, value: role == 'stylish' ? 'stylish' : 'admin');
        await getStoreDetails(context);
        return ApiResult.success(loginModel);
      } else {
        return ApiResult.failure(NetworkExceptions.unauthorizedRequest('Login failed.'));
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.unauthorizedRequest(e.response?.data['message'] ?? e.response?.data['error']));
    }
  }

  Future<ApiResult<LoginModel?>?>? loginWithOtp({
    required String email,
    required String otp,
    required String role,
    required String? storeType,
    required String? stylistLocation,
    required String? stylistFullAddress,
    required BuildContext context,
  }) async {
    try {
      final response = await dioClient.post(
        ApiUrls.loginWithOtpUrl,
        bodyData: role == 'stylish'
            ? {
                'email': email,
                'otp_key': otp,
                "role": role,
              }
            : {
                'email': email,
                'otp_key': otp,
                "role": role,
                'storeType': storeType,
              },
      );

      final loginModel = LoginModel.fromJson(response.data);

      if (loginModel.success ?? false) {
        context.read<GlobalDataCubit>().update(
            loginModel: loginModel,
            userName: loginModel.user?.name ?? loginModel.worker?.name,
            token: loginModel.token,
            userId: loginModel.user?.id ?? loginModel.worker?.id,
            storeNumber: loginModel.user?.storeNumber ?? '');
        dioClient.token = loginModel.token;
        dioClient.dio.options.headers = {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer ${loginModel.token}',
        };
        await SecureStorage().writeSecureData(key: StorageKey.TOKEN, value: loginModel.token!);
        await SecureStorage()
            .writeSecureData(key: StorageKey.USER_TYPE, value: role == 'stylish' ? 'stylish' : 'admin');

        await getStoreDetails(context);
        return ApiResult.success(loginModel);
      } else {
        return ApiResult.failure(NetworkExceptions.unauthorizedRequest('Login failed.'));
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.unauthorizedRequest(e.response?.data['message'] ?? e.response?.data['error']));
    }
  }

  Future<ApiResult<ResendOtpModel?>?>? resendOtp({
    required String email,
    required BuildContext context,
  }) async {
    try {
      final response = await dioClient.post(
        ApiUrls.resendOtpUrl,
        bodyData: {
          'email': email,
        },
      );

      final resendOtpModel = ResendOtpModel.fromJson(response.data as Map<String, dynamic>);
      ReusableSnackbar(
        message: resendOtpModel.message ?? '',
      ).showSnackMessage();

      return ApiResult.success(resendOtpModel);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  /////////// Check User  |||||||||||||\\\\\'

  Future<ApiResult<LoginModel?>?>? checkUser({
    required BuildContext context,
    required String token,
    String userType = 'admin',
  }) async {
    LoginModel userData = LoginModel();
    try {
      dioClient.token = token;
      dioClient.dio.options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${token}'
      };
      final response = await dioClient.get(
        userType == 'stylish'
            ? ApiUrls.checkStylistUrl
            : userType == 'admin'
                ? ApiUrls.sessionAdmin
                : ApiUrls.sessionWorker,
      );

      userData = LoginModel.fromJson(response.data);

      dioClient.token = token;
      dioClient.dio.options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${token}'
      };
      await getStoreDetails(context);
      return ApiResult.success(userData);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound('${e.response?.data['message'] ?? e.response?.data['error']}'));
    }
  }

  Future<ApiResult<CategoryModel?>?>? categoryImage() async {
    try {
      final response = await dioClient.get(
        ApiUrls.category,
      );

      final categoryData = CategoryModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(categoryData);
    } on DioException catch (e) {
      // Handle Dio-specific errors
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<LoginModel?>?>? workerLogin({required WorkerLoginEvent workerLoginEvent}) async {
    try {
      final response = await dioClient.post(
        bodyData: {
          "email": workerLoginEvent.email,
          "password": workerLoginEvent.password,
          "storeNumber": workerLoginEvent.storeNumber,
          "role": workerLoginEvent.role,
        },
        ApiUrls.addUserLoginApi,
      );

      final workerLoginModel = LoginModel.fromJson(response.data as Map<String, dynamic>);
      if (response.statusCode == 200) {
        workerLoginEvent.context?.read<GlobalDataCubit>().update(
            loginModel: workerLoginModel,
            userName: workerLoginModel.user?.name ?? workerLoginModel.worker?.name,
            token: workerLoginModel.token,
            userId: workerLoginModel.user?.id ?? workerLoginModel.worker?.id,
            storeNumber: workerLoginModel.user?.storeNumber ?? workerLoginModel.worker?.storeNumber);

        await SecureStorage().writeSecureData(key: StorageKey.TOKEN, value: workerLoginModel.token ?? '');
        await SecureStorage().writeSecureData(key: StorageKey.USER_TYPE, value: 'worker');
        dioClient.token = workerLoginModel.token;
        dioClient.dio.options.headers = {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer ${workerLoginModel.token}',
        };
      }

      return ApiResult.success(workerLoginModel);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      }
    }
  }

  Future<void> getStoreDetails(BuildContext context) async {
    try {
      final response = await dioClient.get(
        ApiUrls.getStoreDetails,
      );

      final cubit = context.read<GlobalDataCubit>();
      final currentState = cubit.state;

      final makingList =
          (response.data['store']['makingProductList'] as List<dynamic>? ?? []).map((e) => e.toString()).toList();

      final speciality =
          (response.data['store']['specialist'] as List<dynamic>? ?? []).map((e) => e.toString()).toList();

      cubit.update(
        loginModel: currentState.loginModel?.copyWith(
          user: currentState.loginModel?.user?.copyWith(
            productStatus: response.data['store']['productStatus'],
            measurmentStatus: response.data['store']['measurmentStatus'],
            fabricStatus: response.data['store']['fabricStatus'],
            makingProductList: makingList,
            specialist: speciality,
          ),
        ),
        storeImage: response.data['store']['storeImage'],
        storeName: response.data['store']['name'],
        shopName: response.data['store']['shopName'],
        shopAdress: response.data['store']['storeAddress'],
        storeEmail: response.data['store']['email'],
        storeCity: response.data['store']['location'],
        storeMobile: response.data['store']['mobileNumber']?.toString(),
        storeExperience: response.data['store']['experience']?.toString(),
        storeType: response.data['store']['profession']?.toString(),
        profession: response.data['store']['profession']?.toString(),
      );
    } on DioException catch (e) {
      ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
          ? e.response?.data
          : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
    }
  }

  Future<ApiResult<bool>> deleteAccount() async {
    try {
      final response = await dioClient.post(
        ApiUrls.deactivate,
        bodyData: json.encode(
          {"type": "user", "activestatus": false},
        ),
      );
      return ApiResult.success(response.data['success']);
    } on DioException catch (e) {
      if (e.error is SocketException) {
        log('SocketException: ${e.error?.toString()}');
      } else {
        log('DioError: $e');
      }
    } on Exception catch (e) {
      log('Exception: $e');
    } catch (e) {
      log('Error: $e');
    }
    return ApiResult.success(false);
  }
}
