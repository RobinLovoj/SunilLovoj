import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/model/stylist_complete_order_response.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';
import 'package:lovoj/stylist/model/stylist_product_add_model.dart';
import 'package:lovoj/stylist/model/stylist_product_add_reponse.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_contrast_model.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_model.dart';
import 'package:lovoj/stylist/model/stylist_product_search_model.dart';
import 'package:lovoj/stylist/model/stylist_product_update_model.dart';
import 'package:lovoj/stylist/model/stylist_store_search_model.dart';
import 'package:lovoj/stylist/model/stylist_alteration_measurement_response.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart' show BillAlterationProduct;

class StylistRepo {
  DioClient dioClient;
  StylistRepo({
    required this.dioClient,
  });

  Future<ApiResult<StylistAssignedAppointments?>> stylistAppointmentList() async {
    try {
      var response = await dioClient.get(ApiUrls.stylistAppointmentList);

      StylistAssignedAppointments result = StylistAssignedAppointments.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<String>> stylistStatrtJourney(String appointmentId) async {
    try {
      var response = await dioClient.put(
        ApiUrls.stylistStartJourney,
        queryParameters: {
          "appointment_id": appointmentId,
        },
      );
      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<String>> stylistEndJourney(String appointmentId, String otp) async {
    try {
      var response = await dioClient.put("${ApiUrls.stylistEndJourney}$appointmentId", data: {
        "status": "reached",
        "otp": otp,
      });
      return ApiResult.success(response.data['message']);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistMeasurementOrderDetails>> stylistGetMeasurementOrderDetails(
      String appointmentId, String customerId) async {
    try {
      var response = await dioClient.get(
        "${ApiUrls.stylistMeasruementOrderDetails}/$appointmentId",
      );

      StylistMeasurementOrderDetails result = StylistMeasurementOrderDetails.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylsitProductSearchModel>> setylistSearchProduct(String query, String? gender) async {
    try {
      var response = await dioClient.get(
        ApiUrls.stylistsearchproduct,
        queryParameters: {
          "search": query,
          if (gender != null) "genderName": gender,
        },
      );

      StylsitProductSearchModel result = StylsitProductSearchModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<bool>> deleteProduct(String query) async {
    try {
      var response = await dioClient.delete(ApiUrls.stylistdeleteproduct, queryParameters: {'product_id': query});

      return ApiResult.success(response.data['success']);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<FabImage?>> productFabricSearch(String dashNumber) async {
    try {
      var response = await dioClient.get(ApiUrls.stylistproductFabricSearch, queryParameters: {'search': dashNumber});
      if (response.data['totalCount'] > 0) {
        FabImage fabric = FabImage.fromJson(response.data['fabrics'][0]);
        return ApiResult.success(fabric);
      }
      return ApiResult.success(null);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistProductAddedResponseModel>> addOrUpdateProduct(
      StylistProductAddModel newProduct, StylistProductUpdateModel updateProduct) async {
    try {
      StylistProductAddedResponseModel result = StylistProductAddedResponseModel();
      if ((updateProduct.products?.length ?? 0) > 0) {
        try {
          debugPrint("[Stylist][UPDATE] Payload => ${updateProduct.toJson()}");
        } catch (_) {}
        await dioClient.put(
          ApiUrls.stylistproductAddorUpdate,
          data: updateProduct.toJson(),
        );
      }
      if ((newProduct.products?.length ?? 0) > 0) {
        try {
          debugPrint("[Stylist][ADD] Payload => ${newProduct.toJson()}");
        } catch (_) {}
        var response = await dioClient.post(
          ApiUrls.stylistproductAddorUpdate,
          bodyData: newProduct.toJson(),
        );
        result = StylistProductAddedResponseModel.fromJson(response.data);
      }
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistProductMeasurementModel>> getProductMeasurement(String category, String gender) async {
    try {
      var response = await dioClient.get(
        ApiUrls.stylistGetProductMeasuremnts,
        queryParameters: {'gender': gender, 'category': category},
      );
      StylistProductMeasurementModel result = StylistProductMeasurementModel.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<bool>> addProductMeasurement(
      final String productId, final List<StylistProductMeasurement> measurements, final List<String> voiceNotes, final String readymade) async {
    try {
      print("🔍 DEBUG: ===== REPOSITORY API CALL DEBUG =====");
      print("🔍 DEBUG: Product ID: $productId");
      print("🔍 DEBUG: Measurements count: ${measurements.length}");
      
      final measurementData = measurements.map((m) {
        final jsonData = m.toJson();
        print("🔍 DEBUG: Measurement ${m.type}:");
        print("🔍 DEBUG: - Raw unit: '${m.unit}' (null: ${m.unit == null})");
        print("🔍 DEBUG: - Raw context: '${m.context}' (null: ${m.context == null})");
        print("🔍 DEBUG: - JSON unit: '${jsonData['unit']}' (null: ${jsonData['unit'] == null})");
        print("🔍 DEBUG: - JSON context: '${jsonData['context']}' (null: ${jsonData['context'] == null})");
        return jsonData;
      }).toList();
      
      final bodyData = {
        "measurement": measurementData,
        "voice_notes": voiceNotes,
        "ready_made": readymade,
      };
      
      print("🔍 DEBUG: Final body data:");
      print("🔍 DEBUG: $bodyData");
      print("🔍 DEBUG: ===== REPOSITORY DEBUG END =====");
      
      var response = await dioClient.post(
        "${ApiUrls.stylistproductMeasurementOrContrast}$productId",
        bodyData: bodyData,
      );
      return ApiResult.success((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<bool>> addProductInstruction(
      final String productId, final List<StylistProductSpecialInstruction> inructions) async {
    try {
      var response = await dioClient.post(
        "${ApiUrls.stylistproductMeasurementOrContrast}$productId",
        bodyData: {
          "specialInstruction": inructions.map((m) => m.toJson()).toList(),
        },
      );
      return ApiResult.success((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<String>> uploadNote({String file = '', bool isNote = false, bool isVoice = false}) async {
    try {
      FormData videoBody = FormData();
      videoBody.files.add(MapEntry("adminFabricsImage",
          await MultipartFile.fromFile(file, contentType: isVoice ? null : MediaType('image', 'jpeg'))));

      var response = await dioClient.post(
        ApiUrls.universalImageUpload,
        bodyData: videoBody,
      );
      if ((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400) {
        return ApiResult.success(response.data['Images'][0]['adminFabricsImage'][0][0]);
      } else {
        return ApiResult.failure(NetworkExceptions.notFound(response.data['message']));
      }
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistStoreSearchResponse>> seachStores(
      {bool isSearching = false, String? category, String? name, String, storeNumber, required int page}) async {
    try {
      var data = {'storeType': 'Designer'};
      if (!isSearching && category != null && category.isNotEmpty) {
        data['makingProductList'] = category;
      } else {
        // When searching mode is on, forward name/storeNumber even if empty so
        // the backend can treat empty as "fetch all" for custom products.
        if (isSearching) {
          if (name != null) {
            data['name'] = name; // can be empty string intentionally
          }
          if (storeNumber != null) {
            data['storeNumber'] = storeNumber; // can be empty string intentionally
          }
        } else {
          if (name != null && name.trim().isNotEmpty) {
            data['name'] = name;
          }
          if (storeNumber != null && storeNumber.trim().isNotEmpty) {
            data['storeNumber'] = storeNumber;
          }
        }
      }
      data['page'] = page.toString();

      var response = await dioClient.get(
        ApiUrls.stylistSearchStore,
        queryParameters: data,
      );
      StylistStoreSearchResponse result = StylistStoreSearchResponse.fromJson(response.data);

      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<bool>> savingBill(String orderId, String expectedDate, List<ProductBill> bills, [List<BillAlterationProduct>? alterations]) async {
    try {
      var data = {
        'products': bills.map((p) {
          return {
            '_id': p.productId,
            'price': p.productPrice,
            'store_id': p.storeId,
            "fabric_store_id": p.fabricStoreId,
            "combination": p.roll.map((e) => e.toJson()).toList(),
          };
        }).toList(),
        'order_id': orderId,
        'expected_delivery': expectedDate,
      };
      
      // Add alterations if provided
      if (alterations != null && alterations.isNotEmpty) {
        print("🔍 DEBUG: Adding ${alterations.length} alterations to API request");
        data['alterations'] = alterations.map((a) {
          print("🔍 DEBUG: Alteration - ID: ${a.id}, Name: ${a.productName}, Price: ${a.price}");
          return {
            '_id': a.id,
            'name': a.productName,
            'price': a.price?.toString() ?? '0',
          };
        }).toList();
      } else {
        print("🔍 DEBUG: No alterations to add to API request");
      }
      var response = await dioClient.put(
        ApiUrls.stylistSavingBill,
        data: data,
      );

      return ApiResult.success((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistCompleteOrderResponse>> completeOrder(
      Appointment appointment, String expectedDate, int tax, String advance_payment, String? txnId) async {
    try {
      var data = {
        "address": {
          "full_name": appointment.addressData?.fullName ?? appointment.customerData?.name ?? '',
          "mobile_number": appointment.addressData?.mobileNumber ?? appointment.customerData?.mobileNumber ?? '',
          "address_1": appointment.addressData?.address1 ?? '',
          "email": appointment.addressData?.email ?? appointment.customerData?.email ?? '',
          "landmark": appointment.addressData?.landmark ?? '',
          "pincode": appointment.addressData?.pincode ?? '',
          "city_name": appointment.addressData?.cityName ?? '',
          "state": appointment.addressData?.state ?? '',
          "country": appointment.addressData?.country ?? '',
          "default_address": true
        },
        "appointment_id": appointment.id,
        "tax": tax,
        "expected_delivery": expectedDate,
        "advance_payment": advance_payment,
        "transaction_id": txnId ?? ''
      };
      var response = await dioClient.post(
        ApiUrls.stylistCompleteOrder,
        bodyData: data,
      );
      StylistCompleteOrderResponse result = StylistCompleteOrderResponse.fromJson(response.data);

      return ApiResult.success(result);
    } on DioException catch (e) {
      debugPrint("error ${e.response?.data}");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistFabricCombo>> getFabricRollCombo({required String requieredFabric, required String fabricId, required String stockLocation}) async {

    try {
      // API requires requiredMeters always; send '0' to fetch all rolls
      final Map<String, dynamic> query = {
        'requiredMeters': requieredFabric.trim().isEmpty ? '0' : requieredFabric,
        'id': fabricId,
        'stockLocation': stockLocation,
      };

      var response = await dioClient.get(
        ApiUrls.stylistFabricCombo,
        queryParameters: query,
      );

      StylistFabricCombo result = StylistFabricCombo.fromJson(response.data);
      return ApiResult.success(result);

    } on DioException catch (e) {
      debugPrint("error ${e.response?.data}");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<Map<String, dynamic>>> addAlterationProduct({
    required String customerId,
    required String orderId,
    required List<Map<String, dynamic>> products,
  }) async {
    try {
      final body = {
        "customerId": customerId,
        "orderId": orderId,
        "product": products,
      };
      final response = await dioClient.post(
        ApiUrls.stylistAlterationProduct,
        bodyData: body,
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<Map<String, dynamic>>> addSuperAdminProduct({
    required String name,
  }) async {
    try {
      final response = await dioClient.post(
        ApiUrls.stylistAddSuperAdminProduct,
        bodyData: {"name": name},
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<String>> uploadImage({String file = '', bool isProduct = false}) async {
    try {
      var form = FormData();
      form.files.add(
        MapEntry(
          isProduct ? "QuickOrderImages" : "QuickOrderImages1",
          await MultipartFile.fromFile(
            file,
            contentType: MediaType('image', 'jpeg'),
          ),
        ),
      );
      var response = await dioClient.post(
          isProduct ? ApiUrls.quickOrderProductImageUpload : ApiUrls.quickOrderMeasurementImageUpload,
          bodyData: form);
      return ApiResult.success(response.data[isProduct ? "ownProductImage" : "ownMeasurementImage"]);
    } on DioException catch (e) {
      debugPrint("error ${e.response?.data}");
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<StylistAlterationMeasurementResponse>> addAlterationMeasurement({
    required String customerId,
    required String orderId,
    required List<Map<String, dynamic>> products,
  }) async {
    try {
      final body = {
        "customerId": customerId,
        "orderId": orderId,
        "products": products,
      };
      final response = await dioClient.post(
        ApiUrls.stylistAlterationMeasurement,
        bodyData: body,
      );
      StylistAlterationMeasurementResponse result = StylistAlterationMeasurementResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<Map<String, dynamic>>> addAlterationSpecialInstruction({
    required String customerId,
    required String orderId,
    required List<Map<String, dynamic>> products,
  }) async {
    try {
      final body = {
        "customerId": customerId,
        "orderId": orderId,
        "products": products,
      };
      final response = await dioClient.post(
        ApiUrls.stylistAlterationSpecialInstruction,
        bodyData: body,
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }
}
