import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/auth/presentation/otp/model/reset_password_page.dart';
import 'package:lovoj/auth/presentation/password/model/forgot_password_model.dart';
import 'package:lovoj/auth/presentation/password/model/update_password_model.dart';
import 'package:lovoj/auth/presentation/sign_up/model/check_mail_model.dart';
import 'package:lovoj/auth/presentation/sign_up/model/sign_up_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class SignUpRepo {
  DioClient dioClient;
  SignUpRepo({
    required this.dioClient,
  });

  Future<ApiResult<SignUpModel?>?>? signUp({
    required String name,
    required String countryCode,
    required String email,
    required String storeType,
    required String password,
    required String mobileNumber,
    required BuildContext context,
    required String? otp,
    String? stylishLocation,
    String? stylishFulladdress,
    String? stylishType,
  }) async {
    log('Otp Data ${{
      'name': name,
      'email': email,
      'storeType': storeType.toTitleCase(),
      'password': password,
      'mobileNumber': mobileNumber,
      'otp_key': otp,
      'countryCode': countryCode,
    }}');
    try {
      debugPrint("${storeType == "stylish" ? {
          'name': name,
          'email': email,
          'role': storeType,
          'password': password,
          'mobileNumber': mobileNumber,
          'otp_key': otp,
          'typeOfStylist': stylishType,
          'stylishFullAddress': stylishFulladdress,
          'stylishlocation': stylishLocation,
          'countryCode': countryCode,
        } : {
          'name': name,
          'email': email,
          'storeType': storeType.toTitleCase(),
          'password': password,
          'mobileNumber': mobileNumber,
          'otp_key': otp,
          'countryCode': countryCode,
        }}");
      final response = await dioClient.post(
        storeType == "stylish" ? ApiUrls.stylistSignUp : ApiUrls.registrationUrl,
        bodyData: storeType == "stylish"
            ? {
                'name': name,
                'email': email,
                'role': storeType,
                'password': password,
                'mobileNumber': mobileNumber,
                'otp_key': otp,
                'typeOfStylist': stylishType,
                'stylishFullAddress': stylishFulladdress,
                'stylishlocation': stylishLocation,
                'countryCode': countryCode.replaceFirst('+', ''),
              }
            : {
                'name': name,
                'email': email,
                'storeType': storeType.toTitleCase(),
                'password': password,
                'mobileNumber': mobileNumber,
                'otp_key': otp,
                'countryCode': countryCode.replaceFirst('+', ''),
              },
      );

      final signUpModel = SignUpModel.fromJson(response.data);
      return ApiResult.success(signUpModel);
    } on DioException catch (e) {
      log("Error on Sign Up$e");
      return ApiResult.failure(NetworkExceptions.notFound(e.response!.data['message'] ?? e.response!.data['error']));
    }
  }

  Future<ApiResult<CheckMailModel>?>? checkMail({
    required String email,
    required String mobile,
    required String countryCode,
    required BuildContext context,
    required String type,
  }) async {
    try {
      var body = {};
      if (email.isNotEmpty && email.contains("@")) {
        body['email'] = email;
      }
      if (mobile.isNotEmpty) {
        body['mobileNumber'] = mobile;
      }

      body['countryCode'] = countryCode.replaceFirst('+', '');
      body['type'] = type;
      debugPrint("Sent OTP FIELDS ---> $body $countryCode");
      final response = await dioClient.post(
        ApiUrls.verifyEmailUrl,
        bodyData: body,
      );
      CheckMailModel checkMailModel = CheckMailModel.fromJson(response.data);
      // ReusableSnackbar(
      //   message: checkMailModel.message ?? '',
      //   isDefault: false,
      // ).showSnackMessage();
      return ApiResult.success(checkMailModel);
    } on DioException catch (e) {
      debugPrint("Error Sending Otp $e ${e.type} ${e.response!.data['message'] ?? e.response!.data['error']}");
      return ApiResult.failure(NetworkExceptions.notFound(e.response!.data['message'] ?? e.response!.data['error']));
    }
  }

  Future<ApiResult<ForgotPasswordModel>?>? forgetPassword({
    required String email,
    required BuildContext context,
  }) async {
    try {
      final response = await dioClient.post(
        ApiUrls.forgotPasswordUrl,
        bodyData: {
          'email': email,
        },
      );

      final forgetPassword = ForgotPasswordModel.fromJson(response.data as Map<String, dynamic>);
      ReusableSnackbar(
        message: forgetPassword.message ?? '',
        isDefault: false,
      ).showSnackMessage();

      //   ReusableSnackbar().showSnackMessage(message: forgetPassword.message ?? ''),
      // );

      if (forgetPassword.success == true) {
        await Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ResetPasswordPage(),
        ));
      }

      return ApiResult.success(forgetPassword);
    } on DioException catch (e) {
      ReusableSnackbar(
        message: e.response!.data['message'] ?? e.response!.data['error'],
        isDefault: false,
        isError: true,
      ).showSnackMessage();

      return ApiResult.failure(NetworkExceptions.notFound(e.response!.data['message'] ?? e.response!.data['error']));
    }
  }

  Future<ApiResult<UpdatePasswordModel?>?>? updatePassword({
    required String otp,
    required String password,
    required BuildContext context,
  }) async {
    try {
      final response = await dioClient.post(
        ApiUrls.resetPasswordUrl,
        bodyData: {
          'otp': otp,
          'password': password,
        },
      );

      final updatePasswordModel = UpdatePasswordModel.fromJson(response.data as Map<String, dynamic>);
      ReusableSnackbar(
        message: updatePasswordModel.message ?? '',
      ).showSnackMessage();

      GoRouter.maybeOf(context)?.pop();
      GoRouter.maybeOf(context)?.pop();

      return ApiResult.success(updatePasswordModel);
    } on DioException catch (e) {
      ReusableSnackbar(
        message: 'Invalid Otp',
        isDefault: false,
        isError: true,
      ).showSnackMessage();

      return ApiResult.failure(NetworkExceptions.notFound(e.response!.data['message'] ?? e.response!.data['error']));
    }
  }
}
