import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/worker/add_worker/model/worker_signup_model.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_edit_event.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_signup_worker_event.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/model/delete_worker_model.dart';
import 'package:lovoj/worker/listed_user/model/edit_user_model.dart';
import 'package:lovoj/worker/listed_user/model/listed_worker_model.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';

import '../../../../app/app_urls/api_urls.dart';
import '../../../../root/root_infrastructure/api_result/api_result.dart';
import '../../../../root/root_infrastructure/dio_client/dio_client.dart';
import '../../../../root/root_infrastructure/network_exception/network_exceptions.dart';

class WorkerRepo {
  final DioClient dioClient;

  WorkerRepo({required this.dioClient});

  Future<ApiResult<WorkerSignUpModel?>?>? addUserSignUp({
    WorkerSignUpWorkerEvent? addUserLoginEvent,
  }) async {
    try {
      var formData = FormData.fromMap(
        {
          "name": addUserLoginEvent?.name,
          "email": addUserLoginEvent?.email,
          "password": addUserLoginEvent?.password,
          "role": addUserLoginEvent?.role,
          "location": addUserLoginEvent?.location,
        },
      );
      if (addUserLoginEvent!.imagePath!.length > 4) {
        formData.files.add(
          MapEntry(
            'workerProfileImage',
            await MultipartFile.fromFile(addUserLoginEvent.imagePath!, contentType: MediaType('image', 'jpeg')),
          ),
        );
      }

      final workerSingUpData = await dioClient.post(
        ApiUrls.workerSignUp,
        bodyData: formData,
      );

      final workerAdd = WorkerSignUpModel.fromJson(workerSingUpData.data as Map<String, dynamic>);

      if (workerAdd.success ?? false) {
        BlocProvider.of<WorkerBloc>(addUserLoginEvent.context!).add(ListedWorkerEvent());
        GoRouter.maybeOf(addUserLoginEvent.context!)?.pop();
      }
      return ApiResult.success(workerAdd);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<ListedWorkerModel?>?>? userList() async {
    try {
      final response = await dioClient.get(
        ApiUrls.userListApi,
      );
      final userList = ListedWorkerModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(userList);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<DeleteWorkerModel?>?>? deleteUser({required String token, required String id}) async {
    try {
      final response = await dioClient.delete(
        '${ApiUrls.deleteListApi}/$id',
      );
      final userList = DeleteWorkerModel.fromJson(response.data ?? {});

      return ApiResult.success(userList);
    } on DioException catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<EditUserModel?>?>? editUserUpdate(
    WorkerEditEvent? workerEditEvent,
  ) async {
    try {
      Workers worker = workerEditEvent!.worker;
      var formData = FormData.fromMap({
        "name": worker.name,
        "email": worker.email,
        "role": worker.role,
        "joiningDate": worker.joiningDate,
        "salary": worker.salary,
        "location": worker.location,
        "address": worker.address,
      });
      if (worker.password != null && worker.password!.isNotEmpty) {
        formData.fields.add(MapEntry('password', worker.password!));
      }
      if (worker.workerProfileImage != null &&
          !(worker.workerProfileImage!.startsWith('https') || worker.workerProfileImage!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'workerProfileImage',
          await MultipartFile.fromFile(worker.workerProfileImage!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.aadharCardFront != null &&
          !(worker.aadharCardFront!.startsWith('https') || worker.aadharCardFront!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'aadharCardFront',
          await MultipartFile.fromFile(worker.aadharCardFront!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.aadharCardBack != null &&
          !(worker.aadharCardBack!.startsWith('https') || worker.aadharCardBack!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'aadharCardBack',
          await MultipartFile.fromFile(worker.aadharCardBack!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.panCardFront != null &&
          !(worker.panCardFront!.startsWith('https') || worker.panCardFront!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'panCardFront',
          await MultipartFile.fromFile(worker.panCardFront!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.employmentDocumentPdf1 != null &&
          !(worker.employmentDocumentPdf1!.startsWith('https') || worker.employmentDocumentPdf1!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'employmentDocumentPdf1',
          await MultipartFile.fromFile(worker.employmentDocumentPdf1!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.employmentDocumentPdf2 != null &&
          !(worker.employmentDocumentPdf2!.startsWith('https') || worker.employmentDocumentPdf2!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'employmentDocumentPdf2',
          await MultipartFile.fromFile(worker.employmentDocumentPdf2!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.otherDocument1 != null &&
          !(worker.otherDocument1!.startsWith('https') || worker.otherDocument1!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'otherDocument1',
          await MultipartFile.fromFile(worker.otherDocument1!, contentType: MediaType('image', 'jpeg')),
        ));
      }
      if (worker.otherDocument2 != null &&
          !(worker.otherDocument2!.startsWith('https') || worker.otherDocument2!.startsWith('http'))) {
        formData.files.add(MapEntry(
          'otherDocument2',
          await MultipartFile.fromFile(worker.otherDocument2!, contentType: MediaType('image', 'jpeg')),
        ));
      }

      var response = await dioClient.put(
        '${ApiUrls.editUserUpdateApi}${worker.id}',
        data: formData,
      );
      EditUserModel result = EditUserModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }
}
