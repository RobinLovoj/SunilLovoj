import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/fabric/model/add_fabric_qr.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/model/dash_number_model.dart';
import 'package:lovoj/fabric/model/fabric_gallery_detail_model.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class AddFabricRepo {
  DioClient dioClient;
  AddFabricRepo({
    required this.dioClient,
  });

  Future<ApiResult<GetFabricModel>?>? addFabricApi() async {
    try {
      final response = await dioClient.get(
        ApiUrls.getFabricDropdown,
      );

      final posts = GetFabricModel.fromJson(response.data);

      return ApiResult.success(posts);
    } on Exception catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<CheckFabDashNumberModel>?>? checkDashNumberApi({
    required String dashNumber,
  }
      // BuildContext context,
      ) async {
    try {
      final response = await dioClient.get(
        '${ApiUrls.checkFabDashNumber}',
        queryParameters: {
          'fabDashNumber': dashNumber,
        },
      );
      CheckFabDashNumberModel data = CheckFabDashNumberModel.fromJson(response.data as Map<String, dynamic>);

      if (data.message == 'The fabDashNumber already exists in the database. Please choose another number.') {
        ReusableSnackbar(message: response.data['message'], isDefault: false, isError: true).showSnackMessage();
        return ApiResult.failure(NetworkExceptions.notFound(data.message ?? ''));
      } else {
        ReusableSnackbar(message: response.data['message'], isDefault: false).showSnackMessage();
        return ApiResult.success(data);
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        ReusableSnackbar(message: e.response?.data['message'], isDefault: false, isError: true).showSnackMessage();
      }
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult> addFabricRoll(AddFabricRequestModal addFabricRequest, {String id = ''}) async {
    try {
      if (addFabricRequest.isCopy) {
        if (id.isNotEmpty &&
            addFabricRequest.fabImage != null &&
            addFabricRequest.fabImage!.startsWith('http') == false &&
            addFabricRequest.fabImage!.startsWith('https') == false) {
          FormData body = FormData();
          body.files.add(MapEntry(
              "adminFabricsImage",
              await MultipartFile.fromFile(addFabricRequest.fabImage.toString(),
                  contentType: MediaType('image', 'jpeg'))));
          final imageres = await dioClient.post(ApiUrls.universalImageUpload, bodyData: body);
          addFabricRequest.fabImage = imageres.data['Images'][0]['adminFabricsImage'][0][0];
        }
        var data = json.encode({
          'fabNumber': addFabricRequest.fabNumber,
          'fabName': addFabricRequest.fabName,
          'tilex': addFabricRequest.tilex ?? 5,
          'tiley': addFabricRequest.tiley ?? 5,
          'rotation': addFabricRequest.rotation ?? 0,
          'createdBy': addFabricRequest.createdBy,
          'fabricCategory': addFabricRequest.fabricCategory,
          'fabricBrand': addFabricRequest.fabricBrand,
          'fabricColor': addFabricRequest.fabricColor,
          'fabricQuantity': addFabricRequest.fabricQuantity,
          'fabricComposition': addFabricRequest.fabricComposition,
          'fabricSubCategory': addFabricRequest.fabricSubCategory,
          'fabricMaterial': addFabricRequest.fabricMaterial,
          'fabricPattern': addFabricRequest.fabricPattern,
          'fabricType': addFabricRequest.fabricType,
          'fabricCharacteristics': addFabricRequest.fabricCharacteristics,
          'fabricSeason': addFabricRequest.fabricSeason,
          'shopType': addFabricRequest.shopType,
          'hascode': addFabricRequest.hsnsac,
          'contrast': '54',
          'brightness': '6',
          'fabDashNumber': addFabricRequest.fabDashNumber,
          'fabricDiscount': addFabricRequest.fabricDiscount,
          'perMeterPrice': addFabricRequest.perMeterPrice,
          'storeId': addFabricRequest.storeId,
          'totalRollsLength': addFabricRequest.totalRollsLength,
          'rollDiscount': addFabricRequest.rollDiscount,
          'rollPrice': addFabricRequest.rollPrice,
          'totalRollsPrice': addFabricRequest.totalRollsPrice,
          'fabDescription': addFabricRequest.fabDescription,
          'fabricGsm': addFabricRequest.fabricGsm,
          'fabImage': addFabricRequest.fabImage,
          'glossy': addFabricRequest.glossy,
          'rollInfo': addFabricRequest.rollInfo?.map((e) {
            return {
              "rollLength": e.rollLength,
              "rollIdentity": e.rollIdentity,
              "rackNumber": e.racknumber,
              "stockLocation": e.stockLocation,
              "unit": e.unit,
            };
          }).toList()
        });

        final response = await dioClient.request(
          id.isEmpty ? ApiUrls.userFabricAdd : "${ApiUrls.cuttrUpdateFabric}/$id",
          method: id.isEmpty ? "POST" : "PATCH",
          bodyData: data,
        );

        ReusableSnackbar(message: response.data['message'], isDefault: false).showSnackMessage();

        return ApiResult.success(response.data);
      } else {
        FormData data = FormData.fromMap({
          'fabNumber': addFabricRequest.fabNumber,
          'fabName': addFabricRequest.fabName,
          'tilex': addFabricRequest.tilex ?? 5,
          'tiley': addFabricRequest.tiley ?? 5,
          'rotation': addFabricRequest.rotation ?? 0,
          'createdBy': addFabricRequest.createdBy,
          'fabricCategory': addFabricRequest.fabricCategory,
          'fabricBrand': addFabricRequest.fabricBrand,
          'fabricColor': addFabricRequest.fabricColor,
          'fabricQuantity': addFabricRequest.fabricQuantity,
          'fabricComposition': addFabricRequest.fabricComposition,
          'fabricSubCategory': addFabricRequest.fabricSubCategory,
          'fabricMaterial': addFabricRequest.fabricMaterial,
          'fabricPattern': addFabricRequest.fabricPattern,
          'fabricType': addFabricRequest.fabricType,
          'fabricCharacteristics': addFabricRequest.fabricCharacteristics,
          'fabricSeason': addFabricRequest.fabricSeason,
          'shopType': addFabricRequest.shopType,
          'hascode': addFabricRequest.hsnsac,
          'contrast': '54',
          'brightness': '6',
          'fabDashNumber': addFabricRequest.fabDashNumber,
          'fabricDiscount': addFabricRequest.fabricDiscount ?? 0,
          'perMeterPrice': addFabricRequest.perMeterPrice ?? 0,
          'storeId': addFabricRequest.storeId,
          'totalRollsLength': addFabricRequest.totalRollsLength ?? 0,
          'rollDiscount': addFabricRequest.rollDiscount ?? 0,
          'rollPrice': addFabricRequest.rollPrice ?? 0,
          'totalRollsPrice': addFabricRequest.totalRollsPrice ?? 0,
          'fabDescription': addFabricRequest.fabDescription,
          'fabricGsm': addFabricRequest.fabricGsm,
          'glossy': addFabricRequest.glossy,
          'fabImage': addFabricRequest.fabImage,
        });
        if (addFabricRequest.rollInfo != null) {
          for (var i = 0; i < addFabricRequest.rollInfo!.length; i++) {
            debugPrint("Rolls Adding ${addFabricRequest.rollInfo![i].toJson()}");
            data.fields.add(MapEntry("rollInfo[${i}][rollLength]", "${addFabricRequest.rollInfo![i].rollLength}"));
            data.fields.add(MapEntry("rollInfo[${i}][rollIdentity]", "${addFabricRequest.rollInfo![i].rollIdentity}"));
            data.fields.add(MapEntry("rollInfo[${i}][rackNumber]", "${addFabricRequest.rollInfo![i].racknumber}"));
            data.fields
                .add(MapEntry("rollInfo[${i}][stockLocation]", "${addFabricRequest.rollInfo![i].stockLocation}"));
            data.fields.add(MapEntry("rollInfo[${i}][unit]", "${addFabricRequest.rollInfo![i].unit}"));
          }
        }

        final Response response = await dioClient.post(
          ApiUrls.addFabricRoll,
          bodyData: data,
        );

        ReusableSnackbar(message: response.data['message'], isDefault: false).showSnackMessage();

        return ApiResult.success(response.data);
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        ReusableSnackbar(message: e.response?.data['message'], isDefault: false, isError: true).showSnackMessage();
      }
      if (e.response?.statusCode == 500) {
        ReusableSnackbar(message: e.response?.data['message'], isDefault: false, isError: true).showSnackMessage();
      }
      return ApiResult.failure(NetworkExceptions.getDioException(e)!);
    }
  }

  Future<ApiResult<FabricGalleryResponseModel>?>? getFabricGallery(String storeNumber) async {
    try {
      var response = await dioClient.get("${ApiUrls.fabricGallery}$storeNumber");
      FabricGalleryResponseModel result = FabricGalleryResponseModel.fromJson(response.data);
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

  Future<ApiResult<FabricGalleryDetailResponseModel?>?>? getFabricDetailGallery(
      String fabDashNumber, String storeNumber) async {
    try {
      var response = await dioClient.get(ApiUrls.fabricGalleryDetail,
          queryParameters: {"fabDashNumber": fabDashNumber, "storeNumber": storeNumber});

      FabricGalleryDetailResponseModel result = FabricGalleryDetailResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<AddFabricQr>?>? getQr(String dashNUmber) async {
    try {
      final response = await dioClient.get("${ApiUrls.getFabricQr}$dashNUmber");
      AddFabricQr res = AddFabricQr.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<FindFabricSearchProductModel?>?>? searchFabric(String fabDashNumber, String storeNumber) async {
    try {
      var response = await dioClient.get(
        ApiUrls.findFabricHomePage,
        queryParameters: storeNumber.isNotEmpty
            ? {
                "search": fabDashNumber,
                "storeNumber": storeNumber,
              }
            : {
                "search": fabDashNumber,
              },
      );

      FindFabricSearchProductModel result = FindFabricSearchProductModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<String>> deleteFabric(String id) async {
    try {
      var response = await dioClient.delete("${ApiUrls.deleteFabric}$id");

      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(e.response?.data is String
            ? e.response?.data
            : e.response?.data['message'] ?? e.response?.data['error'] ?? 'Something Went Wrong'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<String?> uploadImage(String path) async {
    String? imageUrl;
    FormData body = FormData();
    body.files.add(
        MapEntry("adminFabricsImage", await MultipartFile.fromFile(path, contentType: MediaType('image', 'jpeg'))));
    final imageres = await dioClient.post(ApiUrls.universalImageUpload, bodyData: body);
    imageUrl = imageres.data['Images'][0]['adminFabricsImage'][0][0];
    return imageUrl;
  }
}
