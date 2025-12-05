import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/business_profile_event.dart';
import 'package:lovoj/profile/event/chaneg_password_event.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/event/factory_email_event.dart';
import 'package:lovoj/profile/event/factory_information_profile.dart';
import 'package:lovoj/profile/event/personal_profile_event.dart';
import 'package:lovoj/profile/model/business_profile_model.dart';
import 'package:lovoj/profile/model/change_password_model.dart';
import 'package:lovoj/profile/model/edit_profile_model.dart';
import 'package:lovoj/profile/model/factory_email_model.dart';
import 'package:lovoj/profile/model/factory_profile_model.dart';
import 'package:lovoj/profile/model/personal_profile_model.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/model/profile_photo_response_model.dart';
import 'package:lovoj/profile/model/store_details_model.dart';
import 'package:lovoj/profile/model/store_profile_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:path_provider/path_provider.dart';

class ProfileRepo {
  DioClient dioClient;
  ProfileRepo({
    required this.dioClient,
  });

  Future<ApiResult<PersonalProfileModel?>?>? personalProfile({required PersonalProfileEvent personalProfile}) async {
    try {
      var formData = {
        "name": personalProfile.request.name,
        "email": personalProfile.request.email,
        "phoneNumber": personalProfile.request.phoneNumber,
        "ownerAddress1": personalProfile.request.ownerAddress1,
        "ownerAddress2": personalProfile.request.ownerAddress2,
        "country": personalProfile.request.country,
        "state": personalProfile.request.state,
        "ownerCityName": personalProfile.request.ownerCityName,
        "ownerAreaPinCode": personalProfile.request.ownerAreaPinCode,
        "uploadAdharCardFront": personalProfile.request.uploadAdharCardFront,
        "uploadAdharCardBack": personalProfile.request.uploadAdharCardBack,
        "uploadPassport": personalProfile.request.uploadPassport,
        "uploadPanCard": personalProfile.request.uploadPanCard,
        "uploadVoterPassportId": personalProfile.request.uploadVoterPassportId,
        "uploadDrivingLicense": personalProfile.request.uploadDrivingLicense,
        "uploadElectricWaterBill": personalProfile.request.uploadElectricWaterBill,
        "uploadBankPassbook": personalProfile.request.uploadBankPassbook,
        "uploadOtherDetails": personalProfile.request.uploadOtherDetails,
        "Nominee": personalProfile.request.nominee.toString() == 'null' ? '' : personalProfile.request.nominee,
        "NomineePhoneNumber": personalProfile.request.nomineePhoneNumber.toString() == 'null'
            ? ''
            : personalProfile.request.nomineePhoneNumber,
        "NomineeAdharNumber": personalProfile.request.nomineeAdharNumber.toString() == 'null'
            ? ''
            : personalProfile.request.nomineeAdharNumber,
      };
      final response = (personalProfile.isForUpdate)
          ? await dioClient.put(
              ApiUrls.personalProfile,
              data: json.encode(formData),
            )
          : await dioClient.post(
              ApiUrls.createPersonalProfile,
              bodyData: json.encode(formData),
            );

      PersonalProfileModel personalProfileModel = PersonalProfileModel.fromJson(response.data as Map<String, dynamic>);
      personalProfile.context.read<GlobalDataCubit>().loginModel!.user!.personalProfileStatus = true;
      return ApiResult.success(personalProfileModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<BusinessProfileModel?>?>? businessProfile({required BusinessProfileEvent businessProfile}) async {
    try {
      var formData = {
        "businessName": businessProfile.request.businessName,
        "businessEmail": businessProfile.request.businessEmail,
        "mobNumber": businessProfile.request.mobNumber,
        "businessAddress1": businessProfile.request.businessAddress1,
        "businessAddress2": businessProfile.request.businessAddress2,
        "city": businessProfile.request.city,
        "cityPinCode": businessProfile.request.cityPinCode,
        "country": businessProfile.request.country,
        "state": businessProfile.request.state,
        "RegistrationNumber": businessProfile.request.registrationNumber,
        "GstNumber": businessProfile.request.gstNumber,
        "PanNumber": businessProfile.request.panNumber,
        "businessPancard": businessProfile.request.businessPancard,
        "businessBankStatementPDF": businessProfile.request.businessBankStatementPdf,
        "businessBankStatementPicture": businessProfile.request.businessBankStatementPicture,
        "businessSalePurchaseFile": businessProfile.request.businessSalePurchaseFile,
        "uploadSelfieWithShop": businessProfile.request.uploadSelfieWithShop,
        "businessProfileImage": businessProfile.request.businessProfileImage,
        "businessInformationCetificate": businessProfile.request.businessInformationCetificate,
        "businessGstCertificate": businessProfile.request.businessGstCertificate,
        "businessElectricWater": businessProfile.request.businessElectricWater,
        "businessVisitingCard": businessProfile.request.businessVisitingCard,
        "businessSaleBillRecord": businessProfile.request.businessSaleBillRecord,
        "businessShopPicture": businessProfile.request.businessShopPicture,
        "businessOtherDocment": businessProfile.request.businessOtherDocment,
      };

      final response = (businessProfile.isForUpdate)
          ? await dioClient.put(
              ApiUrls.businessProfile,
              data: json.encode(formData),
            )
          : await dioClient.post(
              ApiUrls.createBusinessProfile,
              bodyData: json.encode(formData),
            );

      BusinessProfileModel businessProfileModel = BusinessProfileModel.fromJson(response.data);
      businessProfile.context.read<GlobalDataCubit>().loginModel!.user!.businessProfileStatus = true;
      return ApiResult.success(businessProfileModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<BusinessProfileModel?>?>? getProfile({required BusinessProfileEvent businessProfile}) async {
    try {
      final workerSingUpData = await dioClient.post(
        ApiUrls.businessProfile,
        bodyData: {},
      );

      final workerAdd = BusinessProfileModel.fromJson(workerSingUpData.data as Map<String, dynamic>);

      if (workerAdd.success ?? false) {
        ReusableSnackbar(message: workerAdd.message ?? "", isDefault: false, isError: false).showSnackMessage();
      }
      return ApiResult.success(workerAdd);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<SignatureData>> uploadSignature(BuildContext context, String path, {bool isUpdate = false}) async {
    try {
      FormData formData = FormData();
      if (path.startsWith('https') == false || path.startsWith('http') == false) {
        formData.files.add(
          MapEntry(
            'signatureFile1',
            await MultipartFile.fromFile(path, contentType: MediaType('image', 'jpeg')),
          ),
        );
      }
      final response = isUpdate == false
          ? await dioClient.post(
              ApiUrls.profileSignature,
              bodyData: formData,
            )
          : await dioClient.put(
              ApiUrls.profileSignature,
              data: formData,
            );

      final signature = SignatureData.fromJson(response.data['signatureImgDetails']);
      final storeRed = await dioClient.put(
          "${ApiUrls.storeProfile}${context.read<GlobalDataCubit>().loginModel!.user!.storeId}",
          data: json.encode({'storeSignature': signature.signatureFile1}));
      debugPrint("Store Signature Updated:- ${storeRed.statusMessage}");
      context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus = true;

      return ApiResult.success(signature);
    } on DioException catch (e) {
      debugPrint("DioException $e");

      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<FactoryProfileModel?>?>? factoryInformation({
    FactoryInformationEvent? factoryInformationEvent,
  }) async {
    log('factoryImage');
    try {
      FormData formData = FormData();

      final tempDir = await getTemporaryDirectory();
      File file = await File('${tempDir.path}/image.png').create();
      file.writeAsBytesSync(factoryInformationEvent!.unit8!);
      if ((factoryInformationEvent.unit8?.length ?? 0) > 10) {
        formData.files.add(
          MapEntry(
            'signatureFile1',
            await MultipartFile.fromFile(file.path, contentType: MediaType('image', 'jpeg')),
          ),
        );
      }

      if ((factoryInformationEvent.imagePath?.length ?? 0) > 10) {
        formData.files.add(
          MapEntry(
            'signatureFile2',
            await MultipartFile.fromFile(factoryInformationEvent.imagePath!, contentType: MediaType('image', 'jpeg')),
          ),
        );
      }

      final workerSingUpData = (factoryInformationEvent.isForUpdate!)
          ? await dioClient.post(
              ApiUrls.profileSignature,
              bodyData: formData,
            )
          : await dioClient.put(
              ApiUrls.profileSignature,
              data: formData,
            );

      final workerAdd = FactoryProfileModel.fromJson(workerSingUpData.data as Map<String, dynamic>);

      if (workerAdd.success ?? false) {
        ReusableSnackbar(message: workerAdd.message ?? "", isDefault: false, isError: false).showSnackMessage();
        GoRouter.maybeOf(factoryInformationEvent.context)?.pop();
      }
      return ApiResult.success(workerAdd);
    } on Exception catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<EditProfileModel?>?>? editProfile({
    EditProfileEvent? editProfileEvent,
  }) async {
    try {
      FormData formData = FormData();
      if ((editProfileEvent?.imagePath?.length ?? 0) > 10) {
        formData.files.add(
          MapEntry(
            'profileImage',
            await MultipartFile.fromFile(editProfileEvent!.imagePath!, contentType: MediaType('image', 'jpeg')),
          ),
        );
        final reponse = (editProfileEvent.forUpdate)
            ? await dioClient.put(
                ApiUrls.profileImage,
                data: formData,
              )
            : await dioClient.post(
                ApiUrls.profileImage,
                bodyData: formData,
              );

        EditProfileModel workerAdd = EditProfileModel.fromJson(reponse.data as Map<String, dynamic>);

        if (reponse.data['success'] == true) {
          editProfileEvent.context?.read<GlobalDataCubit>().update(profileImage: reponse.data['imageUrl']);
          editProfileEvent.context?.read<GlobalDataCubit>().loginModel!.user!.profilePhotoStatus = true;
        }

        if (workerAdd.success ?? false) {
          ReusableSnackbar(message: workerAdd.message ?? "", isDefault: false, isError: false).showSnackMessage();
        }
        return ApiResult.success(workerAdd);
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
    return null;
  }

  Future<ApiResult<ChangePasswordModel?>?>? changePassword({
    ChangePasswordProfileEvent? changePasswordProfileEvent,
  }) async {
    try {
      final workerSingUpData = await dioClient.post(
        ApiUrls.changePassword,
        bodyData: {
          "currentPassword": changePasswordProfileEvent?.currentPassword,
          "newPassword": changePasswordProfileEvent?.newPassword,
        },
      );

      final workerAdd = ChangePasswordModel.fromJson(workerSingUpData.data as Map<String, dynamic>);

      if (workerAdd.success ?? false) {
        ReusableSnackbar(message: workerAdd.message ?? "", isDefault: false, isError: false).showSnackMessage();
      }
      return ApiResult.success(workerAdd);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<FactoryEmailModel?>?>? factoryEmail({
    FactoryInformationEmailEvent? factoryInformationEmailEvent,
  }) async {
    try {
      bool isUpdate =
          factoryInformationEmailEvent?.isForUpdate != null && factoryInformationEmailEvent?.isForUpdate == true;

      final workerSingUpData = await dioClient.request(
        "${ApiUrls.factoryEmail}",
        method: isUpdate ? 'put' : 'post',
        bodyData: {
          "factoryEmail": factoryInformationEmailEvent?.email,
        },
      );

      final workerAdd = FactoryEmailModel.fromJson(workerSingUpData.data as Map<String, dynamic>);

      if (workerAdd.success ?? false) {
        ReusableSnackbar(message: workerAdd.message ?? "", isDefault: false, isError: false).showSnackMessage();
      }
      return ApiResult.success(workerAdd);
    } on Exception catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<ProfileModel?>?>? profileCompleteData(CompleteProfileEvent event) async {
    try {
      final response = await dioClient.get(
        ApiUrls.profileCompleteData,
      );

      ProfileModel res = ProfileModel.fromJson(response.data);

      if (res.profileImageData != null && res.profileImageData!.imageUrl != null) {}
      return ApiResult.success(res);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StoreProfileModel?>?>? storeProfile({
    StoreProfileUpdateEvent? event,
  }) async {
    try {
      FormData formData = FormData();
      if (event?.isImage == true && (event?.file?.length ?? 0) > 10) {
        formData.files.add(
          MapEntry(
            'storeImage',
            await MultipartFile.fromFile(event!.file!, contentType: MediaType('image', 'jpeg')),
          ),
        );

        final response = await dioClient.put(
          ApiUrls.storeProfile + "${event.id}",
          data: formData,
        );

        StoreProfileModel workerAdd = StoreProfileModel.fromJson(response.data as Map<String, dynamic>);

        if (workerAdd.success == true) {
          event.context?.read<GlobalDataCubit>().update(storeImage:  workerAdd.data!.storeImage);
          print("-----?${event.context?.read<GlobalDataCubit>().storeImage}");
        }

        return ApiResult.success(workerAdd);
      } else {
        formData.fields.add(MapEntry('name', event?.name ?? ''));
        formData.fields.add(MapEntry('mobileNumber', event?.mobileNumber ?? ''));
        formData.fields.add(MapEntry('location', event?.city ?? ''));
        formData.fields.add(MapEntry('experience', event?.experience ?? ''));
        formData.fields.add(MapEntry('profession', event?.storeType ?? ''));
        formData.fields.add(MapEntry('shopName', event?.shopName ?? ''));
        formData.fields.add(MapEntry('storeAddress', event?.shopAdress ?? ''));

        final response = await dioClient.put(
          ApiUrls.storeProfile + "${event?.id}",
          data: formData,
        );
        print("StoreProfileData->${response.data}");

        StoreProfileModel workerAdd = StoreProfileModel.fromJson(response.data as Map<String, dynamic>);

        if (workerAdd.success == true) {
          event?.context?.read<GlobalDataCubit>().update(storeImage: workerAdd.data!.storeImage);
        }

        return ApiResult.success(workerAdd);
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<ProfilePhotosResponseModel?>?>? adminPersonalPhotos(String file, bool isphotos) async {
    try {
      var form = FormData();
      form.files.add(
        MapEntry(
            isphotos ? 'adminPersonalPhotos' : 'adminBusinessPhotos',
            await MultipartFile.fromFile(
              file,
              contentType: MediaType('image', 'jpeg'),
            )),
      );
      var response = await dioClient.post(
        ApiUrls.personalBusinessPhotos,
        bodyData: form,
      );

      final profilePhotosResponseModel = ProfilePhotosResponseModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(profilePhotosResponseModel);
    } on DioException catch (e) {
      debugPrint("Dio Exception Found--> $e", wrapWidth: 1000000000);
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<StoreDetailsResponseModel?>?>? getStoreDetails(BuildContext context) async {
    try {
      final response = await dioClient.get(
        ApiUrls.getStoreDetails,
      );
      StoreDetailsResponseModel result = StoreDetailsResponseModel.fromJson(response.data);
      context.read<GlobalDataCubit>().loginModel!.user!.makingProductList = [];
      for (var mp in response.data['store']['makingProductList'] ?? []) {
        context.read<GlobalDataCubit>().loginModel!.user!.makingProductList.add(mp);
      }
      context.read<GlobalDataCubit>().loginModel!.user!.specialist = [];
      for (var mp in response.data['store']['specialist'] ?? []) {
        context.read<GlobalDataCubit>().loginModel!.user!.specialist.add(mp);
      }

      // First, get the current state to avoid losing existing values
      final cubit = context.read<GlobalDataCubit>();
      final currentState = cubit.state;

      final updatedUser = currentState.loginModel?.user?.copyWith(
        productStatus: response.data['store']['productStatus'],
        measurmentStatus: response.data['store']['measurmentStatus'],
        fabricStatus: response.data['store']['fabricStatus'],
      );

      final updatedLoginModel = currentState.loginModel?.copyWith(
        user: updatedUser,
      );

      cubit.update(
        loginModel: updatedLoginModel,
        storeImage: response.data['store']['storeImage'],
        storeName: response.data['store']['name'],
        shopName: response.data['store']['shopName'],
        shopAdress: response.data['store']['storeAddress'],
        storeEmail: response.data['store']['email'],
        storeCity: response.data['store']['location'],
        storeMobile: response.data['store']['mobileNumber']?.toString(),
        storeExperience: response.data['store']['experience']?.toString(),
        storeType: response.data['store']['profession']?.toString(),
      );
      // context.read<GlobalDataCubit>().loginModel!.user!.productStatus = response.data['store']['productStatus'];
      // context.read<GlobalDataCubit>().loginModel!.user!.measurmentStatus = response.data['store']['measurmentStatus'];
      // context.read<GlobalDataCubit>().loginModel!.user!.fabricStatus = response.data['store']['fabricStatus'];
      // context.read<GlobalDataCubit>().storeImage = response.data['store']['storeImage'];
      // context.read<GlobalDataCubit>().storeName = response.data['store']['name'];
      // context.read<GlobalDataCubit>().shopName = response.data['store']['shopName'];
      // context.read<GlobalDataCubit>().shopAdress = response.data['store']['storeAddress'];
      // context.read<GlobalDataCubit>().storeEmail = response.data['store']['email'];
      // context.read<GlobalDataCubit>().storeCity = response.data['store']['location'];
      // context.read<GlobalDataCubit>().storeMobile =
      //     response.data['store']['mobileNumber'] != null ? response.data['store']['mobileNumber'].toString() : null;
      // context.read<GlobalDataCubit>().storeExperience =
      //     response.data['store']['experience'] != null ? response.data['store']['experience'].toString() : null;
      // context.read<GlobalDataCubit>().storeType =
      //     response.data['store']['profession'] != null ? response.data['store']['profession'].toString() : null;
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      }
    }
  }
}
