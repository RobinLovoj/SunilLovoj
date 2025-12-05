import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/accessories_settings/model/accessories_search.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/customer/model/get_all_measurement_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/model/alteration_product_response_model.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_and_invoice_reponse.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_and_invoice_request.dart';
import 'package:lovoj/quick_order/model/contrast/add_contrast_response.dart';
import 'package:lovoj/quick_order/model/contrast/quick_order_contrast_add.dart';
import 'package:lovoj/quick_order/model/contrast/quick_order_search_fabric_response_model.dart';
import 'package:lovoj/quick_order/model/customer/customer_measurements.dart';
import 'package:lovoj/quick_order/model/customer/customer_product.dart';
import 'package:lovoj/quick_order/model/customer/quick_order_customer_result_model.dart';
import 'package:lovoj/quick_order/model/customer/search_user_model.dart';
import 'package:lovoj/quick_order/model/measurment/add_measurement_response.dart';
import 'package:lovoj/quick_order/model/order_search_response.dart';
import 'package:lovoj/quick_order/model/quick_product/add_product_reponse.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';
import 'package:lovoj/quick_order/model/quick_product/default_style_model.dart';
import 'package:lovoj/quick_order/model/ready_made/ready_made_product_response_model.dart';
import 'package:lovoj/quick_order/model/ready_made/readymade_delete_response_model.dart';
import 'package:lovoj/quick_order/model/ready_made_accessories/acessories_delete_response.dart';
import 'package:lovoj/quick_order/model/ready_made_accessories/ready_made_accessories_response_model.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_Instruction.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_instruction_response.dart';
import 'package:lovoj/quick_order/model/status_mark_response.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/quick_order_setup/model/measurment/get_measurement_response.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/ready_made/model/ready_made_search.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:path_provider/path_provider.dart';

class QuickOrderRepo {
  final DioClient dio;

  QuickOrderRepo({required this.dio});

  Future<ApiResult<QuickOrderCustomerResultModel?>?> createQuickOrderCustomer(
      QuickOrderCustomerEvent? quickOrderCustomerEvent) async {
    try {
      var data = FormData.fromMap({
        "country": quickOrderCustomerEvent?.country ?? "",
        "phoneNumber": quickOrderCustomerEvent?.phoneNumber ?? "",
        "email": quickOrderCustomerEvent?.email ?? "",
        "alternatePhoneNumber": quickOrderCustomerEvent?.alternatePhoneNumber ?? "",
        "customerName": quickOrderCustomerEvent?.customerName ?? "",
        "gender": quickOrderCustomerEvent?.gender ?? "",
        "dateOfBirth": quickOrderCustomerEvent?.dateOfBirth ?? "",
        "address": quickOrderCustomerEvent?.address ?? "",
      });

      if (quickOrderCustomerEvent!.customerFront.isNotEmpty && quickOrderCustomerEvent.customerFront != "No") {
        data.files.add(MapEntry(
          'customerFront',
          await MultipartFile.fromFile(quickOrderCustomerEvent.customerFront, contentType: MediaType('image', 'jpeg')),
        ));
      } else {
        data.fields.add(MapEntry(
          'customerFront',
          'No',
        ));
      }

      if (quickOrderCustomerEvent.customerBack.isNotEmpty && quickOrderCustomerEvent.customerBack != "No") {
        data.files.add(MapEntry(
          'customerBack',
          await MultipartFile.fromFile(quickOrderCustomerEvent.customerBack, contentType: MediaType('image', 'jpeg')),
        ));
      } else {
        data.fields.add(MapEntry(
          'customerBack',
          'No',
        ));
      }

      if (quickOrderCustomerEvent.customerSide.isNotEmpty && quickOrderCustomerEvent.customerSide != "No") {
        data.files.add(MapEntry(
          'customerSide',
          await MultipartFile.fromFile(quickOrderCustomerEvent.customerSide, contentType: MediaType('image', 'jpeg')),
        ));
      } else {
        data.fields.add(MapEntry(
          'customerSide',
          'No',
        ));
      }

      bool isUpdate = quickOrderCustomerEvent.isUpdate;

      var response = await dio.request(
        isUpdate
            ? "${ApiUrls.quickOrderCustomerUpdate}${quickOrderCustomerEvent.id}"
            : ApiUrls.qucickOrderCreateCustomer,
        method: isUpdate ? 'PUT' : 'POST',
        bodyData: data,
      );

      final result = QuickOrderCustomerResultModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      debugPrint("Error Creating Customer $e");
      return ApiResult.failure(
        NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Error'),
      );
    }
  }

  Future<ApiResult<QucikOrderSearchUserModel?>?>? search(String query) async {
    try {
      var response = await dio.get("${ApiUrls.quickOrdersearchUser}", queryParameters: {"search": query});

      QucikOrderSearchUserModel result = QucikOrderSearchUserModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSearchFabricResponseModel?>?>? searchFabric(
      String fabDashNumber, String storeNumber, String category) async {
    try {
      debugPrint("${category.isEmpty ? {
          "fabDashNumber": fabDashNumber,
          "storeNumber": storeNumber,
        } : {
          "fabDashNumber": fabDashNumber,
          "storeNumber": storeNumber,
          'category': category,
        }}");
      var response = await dio.get(ApiUrls.quickOrderSearchFabric,
          queryParameters: category.isEmpty
              ? {
                  "fabDashNumber": fabDashNumber,
                  "storeNumber": storeNumber,
                }
              : {
                  "fabDashNumber": fabDashNumber,
                  "storeNumber": storeNumber,
                  'category': category,
                });
      QuickOrderSearchFabricResponseModel result = QuickOrderSearchFabricResponseModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ProductListModel?>?>? allProducts(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickORderSetupProductGet}$storeId",
      );
      if (response.statusCode == 200) {
        ProductListModel result = ProductListModel.fromJson(response.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ProductListModel?>?>? searchProducts({String query = ' = ', String storeId = ''}) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickORderSetupProductGet}$storeId",
        queryParameters: {'categoryName': query},
      );
      if (response.statusCode == 200) {
        ProductListModel result = ProductListModel.fromJson(response.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<DefaultStyleList?>?>? defaultTextStyleTransition(String id) async {
    try {
      debugPrint("Fething Product Styles");
      var response = await dio.get(
        "${ApiUrls.quickOrderDefaultStyles}/$id",
      );
      if (response.statusCode == 200) {
        DefaultStyleList result = DefaultStyleList.fromJson(response.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ProductListModel?>?>? searchSubProducts(
      {String storeId = '', String query = '', String category = '', String gender = ''}) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickORderSetupProductGet}$storeId",
        queryParameters: {'subCategoryName': query, 'categoryName': category, 'genderName': gender},
      );
      if (response.statusCode == 200) {
        ProductListModel result = ProductListModel.fromJson(response.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<bool>> checkOrderNumber(String orderID) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderCheckOrderNumber}$orderID",
      );
      if (response.statusCode == 200) {
        if (response.data['message'].toString().trim().toLowerCase() ==
            "The orderNumber is available.".trim().toLowerCase()) {
          return ApiResult.success(true);
        }
        return ApiResult.success(false);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSetupGetMeasurement?>?> getMeasurementList(
      {String storeId = '', String gender = '', String cat = '', bool ownFlag = false}) async {
    try {
      Map<String, dynamic> query = {};
      query['ownFlag'] = ownFlag;
      if (cat.isNotEmpty) {
        query['categoriename'] = cat;
      }
      var response = await dio.get(
        ApiUrls.quickOrderSetupAllMeasurments,
        queryParameters: {
          'categoriename': cat,
          'gender': gender,
        },
      );
      // var response = await dio.get("${ApiUrls.quickOrderSetupGetMeasurments}$storeId", queryParameters: query);
      final QuickOrderSetupGetMeasurement result = QuickOrderSetupGetMeasurement.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderAddProductResponse>?>? addProductsCustomer(QuickOrderCustomerAddProductEvent event) async {
    try {
      var response;
      if (event.haveUpdate && event.updateProduct != null && (event.updateProduct!.productData?.length ?? 0) > 0) {
        // Debug: Log update payload including isLovojFabric if present
        try {
          debugPrint("[QuickOrder][UPDATE] Payload => ${json.encode(event.updateProduct?.toJson())}");
        } catch (_) {}
        response =
            await dio.put("${ApiUrls.quickOrderProductUpdate}${event.orderId}", data: event.updateProduct?.toJson());
      }

      if (event.haveNew) {
        // Debug: Log add payload including isLovojFabric per product
        try {
          debugPrint("[QuickOrder][ADD] Payload => ${json.encode(event.product.toJson())}");
        } catch (_) {}
        response = await dio.post(
          ApiUrls.quickOrderCustomerAddProduct,
          bodyData: json.encode(event.product.toJson()),
        );
      }

      QuickOrderAddProductResponse result = QuickOrderAddProductResponse.fromJson(response.data);

      return ApiResult.success(result);
    } on DioException catch (e) {
      debugPrint("Error Saving Product: ${e.response?.data['message'] ?? e.response?.data['error']} ");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<QuickOrderAddMeasurementResponse>?>? addCustomMeasurement(
      CustomMeasurementAdditemEvent event) async {
    try {
      // 2. Then call the API
      debugPrint("Sending --> ${event.customMeasurementAdd.toJson()}");

      var response = await dio.post(
        event.type == 'product' ? ApiUrls.customMeasurementAddItem : ApiUrls.alterationMeasurement,
        bodyData: json.encode(
          event.customMeasurementAdd.toJson(),
        ),
      );

      QuickOrderAddMeasurementResponse result = QuickOrderAddMeasurementResponse.fromJson(response.data);

      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");

      // You already saved locally, so just return failure here
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<String>> uploadtImage({String file = '', bool isProduct = false}) async {
    try {
      var form = FormData();
      form.files.add(MapEntry(isProduct ? 'QuickOrderImages' : 'QuickOrderImages1',
          await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));

      var response = await dio.post(
        isProduct ? ApiUrls.quickOrderProductImageUpload : ApiUrls.quickOrderMeasurementImageUpload,
        bodyData: form,
      );

      return ApiResult.success(response.data[isProduct ? 'ownProductImage' : 'ownMeasurmentImage']);
    } on DioException catch (e) {
      debugPrint("Dio Exception Found--> $e", wrapWidth: 1000000000);
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<CustomerProducts>?>? getAllProduct(String cutomerId, String orderId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderOrderProducts}$cutomerId",
        queryParameters: {'orderNumber': orderId},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        CustomerProducts result = CustomerProducts.fromJson(response.data);

        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<CustomerMeasurements>> customermeasurments({String cutomerId = '', String category = ''}) async {
    try {
      debugPrint("Mesaurement For -->");
      var response = await dio.get(
        "${ApiUrls.quickOrderCustomeExistingMeasurement}$cutomerId",
        queryParameters: {'name': category},
      );
      if (response.statusCode == 200) {
        final result = CustomerMeasurements.fromJson(response.data);
        return ApiResult.success(result);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  MediaType _getAudioContentType(String filePath) {
    if (filePath.endsWith('.mp3')) return MediaType('audio', 'mpeg');
    if (filePath.endsWith('.wav')) return MediaType('audio', 'wav');
    if (filePath.endsWith('.m4a')) return MediaType('audio', 'x-m4a');
    if (filePath.endsWith('.ogg')) return MediaType('audio', 'ogg');
    return MediaType('audio', 'mpeg');
  }

  Future<ApiResult<String>> uploadtNote({String file = '', bool isNote = false, bool isVoice = false}) async {
    try {
      var form = FormData();

      debugPrint("isVoice $isVoice, isNote $isNote, file $file,");
      if (isNote) {
        debugPrint("Uploading Notes Bytes");

        form.files.add(
            MapEntry('InstructionNotes', await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));
      } else if (isVoice) {
        debugPrint("Uploading Voice Bytes");
        final contentType = _getAudioContentType(file);
        form.files.add(MapEntry('InstructionVoice', await MultipartFile.fromFile(file, contentType: contentType)));
      } else {
        form.files.add(
            MapEntry('InstructionPhoto', await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));
      }

      var response = await dio.post(
        ApiUrls.quickOrderInstructionUpload,
        bodyData: form,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (isVoice) {
          return ApiResult.success(response.data['specialInstructions'][0]['instructionVoice'][0][0]);
        } else if (isNote) {
          return ApiResult.success(response.data['specialInstructions'][0]['instructionNotes'][0][0]);
        } else {
          return ApiResult.success(response.data['specialInstructions'][0]['instructionPhoto'][0][0]);
        }
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderAddSpcInstResponse>?>? addInstruction(AddSpecialInstruction instructions,
      {String type = 'product'}) async {
    try {
      var response = await dio.post(
        type == 'product' ? ApiUrls.quickOrderSpecialInsturctionsAdd : ApiUrls.alterationSpecialInst,
        bodyData: json.encode(
          instructions.toJson(),
        ),
      );

      debugPrint("Check Data 0 " + json.encode(instructions.toJson().toString()));

      QuickOrderAddSpcInstResponse result = QuickOrderAddSpcInstResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtonThread>?>? getAllColors(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtonThreads}/$storeId",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        QuickOrderSetupOwnButtonThread res = QuickOrderSetupOwnButtonThread.fromJson(response.data);
        return ApiResult.success(res);
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<EmbroideryThreadOwn>?>? getAllThreadColors(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnEmbroideryThreadColor}/$storeId",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        EmbroideryThreadOwn res = EmbroideryThreadOwn.fromJson(response.data);
        return ApiResult.success(res);
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtons?>?>? getAllButtons(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtons}/$storeId",
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        QuickOrderSetupOwnButtons res = QuickOrderSetupOwnButtons.fromJson(response.data);
        return ApiResult.success(res);
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtonHoles?>?>? getAllButtonHoles(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtonHoles}/$storeId",
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        QuickOrderSetupOwnButtonHoles res = QuickOrderSetupOwnButtonHoles.fromJson(response.data);
        return ApiResult.success(res);
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<EmbroideryOwnFont?>?>? getAllFonts(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetownFontsList}/$storeId",
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        EmbroideryOwnFont res = EmbroideryOwnFont.fromJson(response.data);
        return ApiResult.success(res);
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<String>> uploadContrastImage({String file = ''}) async {
    try {
      var form = FormData();
      form.files.add(
          MapEntry('contrastStylePhoto', await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));

      var response = await dio.post(
        ApiUrls.quickOrderContrastImageUpload,
        bodyData: form,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult.success(response.data['specialContrast'][0]['contrastStylePhoto'][0][0]);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderAddContrastResponse>?>? contrastSave(QuickOrderContrastAdd contrast) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderContrastAdd,
        bodyData: json.encode(
          contrast.toJson(),
        ),
      );
      QuickOrderAddContrastResponse result = QuickOrderAddContrastResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ReadyMadeSetupSearch>?>? searchReadyMade(String storeId,
      {String query = '', bool isId = false}) async {
    try {
      final queryParms = isId ? {'id': query, 'storeId': storeId} : {'search': query, 'storeId': storeId};
      final response = await dio.get(
        ApiUrls.quickOrderSetupReadymadeGallery,
        queryParameters: queryParms,
      );

      ReadyMadeSetupSearch result = ReadyMadeSetupSearch.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<AccessoriesSetupSearch>?>? searchAccessories(String storeId,
      {String query = '', bool isId = false}) async {
    try {
      final queryParms = isId ? {'id': query, 'storeId': storeId} : {'search': query, 'storeId': storeId};
      final response = await dio.get(
        ApiUrls.quickOrderSetupAccessoriesgallery,
        queryParameters: queryParms,
      );

      AccessoriesSetupSearch result = AccessoriesSetupSearch.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<String>?>? addCustomerMeasurementCustom(CustomerMeasurementCustomEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.customerMeasurementCustome,
        bodyData: json.encode(
          event.customerMeasurementCustom.toJson(),
        ),
      );

      debugPrint("Check measerment data " + event.customerMeasurementCustom.toJson().toString());

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult.success(response.data['message']);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<GetAllMeasurementModel?>?> getAllMeasurements(String customerId,
      {String? name, String? productId}) async {
    try {
      var query = name != null && productId != null
          ? {'customerId': customerId, 'name': name, 'productId': productId}
          : name == null && productId != null
              ? {'customerId': customerId, 'productId': productId}
              : name != null && productId == null
                  ? {'customerId': customerId, 'name': name}
                  : {'customerId': customerId};
      var response = await dio.get(
        ApiUrls.getAllMeasurements,
        queryParameters: query,
      );

      GetAllMeasurementModel result = GetAllMeasurementModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");

      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderMarkStatus>?>? orderStatusMark({String? customerId, bool status = false}) async {
    debugPrint("Checking Customer ID " + customerId! + status.toString());

    try {
      var response = await dio.post(
        ApiUrls.quickOrderStatusMark,
        bodyData: {
          "customerId": customerId,
          "markedStatus": status,
        },
      );

      debugPrint(response.toString());

      QuickOrderMarkStatus res = QuickOrderMarkStatus.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");

      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<QuickOrderSearchOrderResult>?>? searchOrder(String query, {bool isOrder = true}) async {
    debugPrint("This Search Order API");

    try {
      var response = await dio.get(
        ApiUrls.quickOrderOrderNumberSearch,
        queryParameters: isOrder ? {"type": "Offline", "orderNumber": query} : {"type": "Offline", "customerId": query},
      );
      QuickOrderSearchOrderResult res = QuickOrderSearchOrderResult.fromJson(response.data);

      if (res.customerDetails != null) {
        for (var customerDetail in res.customerDetails!) {
          final orderNumber = customerDetail.quickOrderStatus?.orderNumber;
          if (orderNumber != null) {
            QuickOrderFormState().order.value.orderNumber = orderNumber;
          }
        }
      }
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<String>?>? discardOrder(String customerId) async {
    try {
      final respone = await dio.post(
        ApiUrls.quickOrderDiscard,
        bodyData: {"customerId": customerId},
      );

      return ApiResult.success(respone.data['message']);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<MasterTailorQrCodeResponseModel>?> createProductQr({
    required String orderNumber,
    required String orderId,
    required String productId,
    String? fabricImage,
    String? productName,
    String? fabricName,
    String? fabricMaterial,
    String? unit,
    String? pId,
    String? quantity,
    String? qrflag,
    DateTime? createdTime,
    DateTime? deliveryDate,
  }) async {
    try {
      final Map<String, dynamic> body = {
        "orderNumber": orderNumber,
        if (fabricImage != null) "fabric_image": fabricImage,
        if (productName != null) "product_name": productName,
        if (quantity != null) "quantity": quantity,
        "orderId": orderId,
        "productId": productId,
        if (fabricName != null) "fabric_name": fabricName,
        if (fabricMaterial != null) "fabric_material": fabricMaterial,
        if (unit != null) "unit": unit,
        if (pId != null) "product_number": pId,
        if (qrflag != null) "qrflag": qrflag,
        if (createdTime != null) "created_time": createdTime.toUtc().toIso8601String(),
        if (deliveryDate != null) "delivery_date": deliveryDate.toUtc().toIso8601String(),
      };

      final resp = await dio.post(
        ApiUrls.quickOrderProductQr,
        bodyData: json.encode(body),
      );

      MasterTailorQrCodeResponseModel res = MasterTailorQrCodeResponseModel.fromJson(resp.data);
      // debugPrint('res-> : ${res.toJson()}');
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  /// Fetch existing product QR without creating a new one.
  /// This uses GET /quick/product_qr/:productId so that QR is only CREATED once (e.g. when cutter finishes),
  /// and all other roles just read the stored QR.
  Future<ApiResult<MasterTailorQrCodeResponseModel>?> fetchProductQr({
    required String productId,
  }) async {
    try {
      final resp = await dio.get('${ApiUrls.masterTailorQrCodeApi}$productId');
      final MasterTailorQrCodeResponseModel res =
          MasterTailorQrCodeResponseModel.fromJson(resp.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<ReadyMadeProductResponseModel>?>? saveReadyMadeProduct(
      QuickOrderSaveReadyMadeProductEvent event) async {
    debugPrint("This Ready Made API");

    try {
      final respone = await dio.post(
        ApiUrls.quickOrderReadyMadeSaveProduct,
        bodyData: json.encode({
          "customerId": event.readyMadeproductSave.customerId,
          "products": event.readyMadeproductSave.products?.map((e) {
                return {
                  "gender": e.gender,
                  "productName": e.productName,
                  "ReadymadeProductImage": e.productImage,
                  "productNumber": e.productNumber,
                  "productPrice": e.productPrice,
                  "Size": {e.size!.key.toString().toLowerCase(): e.size?.value ?? 1}
                };
              }).toList() ??
              []
        }),
      );

      ReadyMadeProductResponseModel res = ReadyMadeProductResponseModel.fromJson(respone.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      debugPrint("Body ${json.encode({
            "customerId": event.readyMadeproductSave.customerId,
            "products": event.readyMadeproductSave.products?.map((e) {
                  return {
                    "gender": e.gender,
                    "productName": e.productName,
                    "ReadymadeProductImage": e.productImage,
                    "productNumber": e.productNumber,
                    "productPrice": e.productPrice,
                    "Size": {e.size!.key.toString().toLowerCase(): e.size!.value}
                  };
                }).toList() ??
                []
          })}");
      log("Dio Exception Found--> $e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<ReadyMadeAccessoriesResponseModel>> saveReadyMadeAccessories(
      QuickOrdersaveReadyMadeAccessoriesEvent event) async {
    try {
      final respone = await dio.post(
        ApiUrls.quickOrderReadymadeSaveAccessories,
        bodyData: json.encode(event.readyMadeAccessoriesSave),
      );

      debugPrint("Ready Made Accessories + " + json.encode(event.readyMadeAccessoriesSave));

      // Parse the response data
      Map<String, dynamic> responseData;
      if (respone.data is String) {
        try {
          responseData = json.decode(respone.data);
        } catch (e) {
          // If the response is a plain text error message
          return ApiResult.failure(
            NetworkExceptions.notFound(respone.data.toString()),
          );
        }
      } else {
        responseData = respone.data;
      }

      ReadyMadeAccessoriesResponseModel res = ReadyMadeAccessoriesResponseModel.fromJson(responseData);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("Dio Exception Found--> $e");
      String errorMessage = 'An error occurred';

      if (e.response?.data is String) {
        errorMessage = e.response?.data.toString() ?? errorMessage;
      } else if (e.response?.data is Map) {
        errorMessage = e.response?.data['message'] ?? e.response?.data['error'] ?? errorMessage;
      }

      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(errorMessage));
      }
    } catch (e) {
      log("Unexpected error: $e");
      return ApiResult.failure(NetworkExceptions.notFound(e.toString()));
    }
  }

  Future<ApiResult<ReadyMadeSetupGallary>?>? getReadyMades() async {
    try {
      var response = await dio.get(ApiUrls.quickOrderSetupReadymadeGallery);
      ReadyMadeSetupGallary result = ReadyMadeSetupGallary.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<AccessoriesSetupGallary>?>? getAccessories() async {
    try {
      var response = await dio.get(ApiUrls.quickOrderSetupAccessoriesgallery);
      AccessoriesSetupGallary result = AccessoriesSetupGallary.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<BillandInvoiceResponse>?>? saveInvoice(BillandInvoiceRequest request) async {
    try {
      debugPrint("Saving Bill ---> ${jsonEncode(
        request.toJson(),
      )}");
      var response = await dio.post(
        ApiUrls.quickOrderBillAndInvoice,
        bodyData: jsonEncode(
          request.toJson(),
        ),
      );
      BillandInvoiceResponse res = BillandInvoiceResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<bool>> deleteCustomerProduct(String orderId, String productId) async {
    try {
      final response = await dio.delete(
        ApiUrls.quickOrderCustomerDeleteProduct,
        data: json.encode({"orderId": orderId, "arrayName": "customerProduct", "itemId": productId}),
      );
      return ApiResult.success(response.data['success']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<ApiResult<AlterationProductResponse>?> alterationProduct(AlterationProductEvent event) async {
    try {
      // 2. Then Call API
      final requestBody = json.encode({
        "customerId": event.customerId,
        "product": event.product.map(
          (e) {
            return {
              "name": e.alterProductName,
              "categories": [
                {
                  "alteration": [
                    {
                      "alterationFrontImage": e.alterfrontImages,
                      "alterationBackImage": e.alterbackImages,
                    }
                  ]
                }
              ]
            };
          },
        ).toList(),
      });

      final response = await dio.post(
        ApiUrls.alterationProduct,
        bodyData: requestBody,
      );

      final result = AlterationProductResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("Dio Exception Found --> $e");
      return ApiResult.failure(e.message as NetworkExceptions);
    }
  }

  Future<ApiResult<ReadyMadeDeleteResponseModel>> deleteReadyMadeProduct(String orderId, String productId) async {
    try {
      final response = await dio.delete(
        "${ApiUrls.quickOrderReadyMadeSaveProduct}?documentId=$orderId&productId=$productId",
      );

      ReadyMadeDeleteResponseModel res = ReadyMadeDeleteResponseModel.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Server Error'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error'] ?? 'Product not found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Invalid request'));
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(
            e.response?.data['message'] ?? e.response?.data['error'] ?? 'Failed to delete product'));
      }
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.notFound('An unexpected error occurred'));
    }
  }

  Future<ApiResult<AccessoryRemovalResponse>> deleteReadyMadeAccessories(String documentId, String accessoryId) async {
    try {
      final response = await dio.delete(
        '${ApiUrls.quickOrderReadymadeSaveAccessories}?documentId=$documentId&accessoryId=$accessoryId',
      );

      AccessoryRemovalResponse res = AccessoryRemovalResponse.fromJson(response.data);

      return ApiResult.success(res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'),
        );
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'),
        );
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'),
        );
      } else {
        return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'),
        );
      }
    }
  }

  Future<ApiResult<bool>> deletAlteration(String documentId, String alterationId) async {
    try {
      final response = await dio.delete(
        ApiUrls.quickOrderReadymadeSaveAccessories,
        data: json.encode({"orderId": documentId, "arrayName": "alterationProduct", "itemId": alterationId}),
      );
      return ApiResult.success(response.data['success']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else if (e.response?.statusCode == 400) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      }
    }
  }

  Future<String?> fetchQuickOrderPdf({required String orderNumber}) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/preview_orderNumber.pdf');
      final dioInstance = sl<DioClient>();
      final url = '${ApiUrls.baseUrl}/quick/customer/download-bill?productId=${Uri.encodeComponent(orderNumber)}';
      final response = await dioInstance.downloadData(
        url,
        tempFile.path,
      );
      if (response?.statusCode == 200 && await tempFile.exists() && (await tempFile.length()) > 0) {
        return tempFile.path;
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('PDF download error: $e');
      return null;
    }
  }
}
