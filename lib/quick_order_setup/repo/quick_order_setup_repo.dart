import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/model/button/add_buton_thread_response.dart';
import 'package:lovoj/quick_order_setup/model/button/add_button_hole_response.dart';
import 'package:lovoj/quick_order_setup/model/button/add_button_response.dart';
import 'package:lovoj/quick_order_setup/model/button/button_hole_list.dart';
import 'package:lovoj/quick_order_setup/model/button/button_list.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_color.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_thread_color_response.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/thread_colors.dart';
import 'package:lovoj/quick_order_setup/model/font/embroidery_font_response.dart';
import 'package:lovoj/quick_order_setup/model/font/font_list.dart';
import 'package:lovoj/quick_order_setup/model/measurment/add_measurement_reposne.dart';
import 'package:lovoj/quick_order_setup/model/measurment/get_measurement_response.dart';
import 'package:lovoj/quick_order_setup/model/measurment/measurment_list.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_response.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/quick_order_setup/model/sub_styles_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class QuickOrderSetupRepo {
  final DioClient dio;
  QuickOrderSetupRepo({required this.dio});

  Future<ApiResult<QuickOrderSetupGetProductResponse?>?>? styles(String gender, String cat) async {
    try {
      Map<String, String> query = {};
      if (gender.isNotEmpty) {
        query['genderName'] = gender;
      }
      if (cat.isNotEmpty) {
        query['categoryName'] = cat;
      }

      var response = await dio.get(
        ApiUrls.quickOrderSetupLibraryGet,
        queryParameters: query,
      );

      QuickOrderSetupGetProductResponse res = QuickOrderSetupGetProductResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.data != null) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupGetProductResponse?>?>? libraryproducts() async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupLibraryGet,
      );

      QuickOrderSetupGetProductResponse res = QuickOrderSetupGetProductResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.data != null) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<SubStylesModel?>?>? updateFlag(String id) async {
    try {
      var response = await dio.put(
        "${ApiUrls.quickOrderSetupUpdateFlag}$id",
      );

      SubStylesModel res = SubStylesModel(
          success: true, message: response.data['message'], subProduct: SubProduct.fromJson(response.data['data']));
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupButtonList?>?>? getAllButtons(String category) async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupGetButtons,
        queryParameters: {'name': category},
      );

      QuickOrderSetupButtonList res = QuickOrderSetupButtonList.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupButtonHoleList?>?>? getAllButtonHoles(String category) async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupButtonHoles,
        queryParameters: {'name': category},
      );

      QuickOrderSetupButtonHoleList res = QuickOrderSetupButtonHoleList.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupFonts?>?>? getAllFonts() async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupFontsList,
      );

      QuickOrderSetupFonts res = QuickOrderSetupFonts.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupMeasurmentList>?>? getAllMeasurments(String category, String gender) async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupAllMeasurments,
        queryParameters: {
          'categoriename': category,
          'gender': gender,
        },
      );

      QuickOrderSetupMeasurmentList res = QuickOrderSetupMeasurmentList.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupButtonThreads>?>? getAllColors() async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupColor,
      );

      QuickOrderSetupButtonThreads res = QuickOrderSetupButtonThreads.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupColors>?>? getAllThreadColors() async {
    try {
      var response = await dio.get(
        ApiUrls.quickOrderSetupThreadColor,
      );
      QuickOrderSetupColors res = QuickOrderSetupColors.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupProductAddResponse?>?> addAdminProduct(QuickOrderSetupAddProductEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupProductadd,
        bodyData: json.encode(event.request),
      );

      final ctx = sl<NavigationService>().navigatorKey.currentContext;

      if (ctx != null) {
        FormData data = FormData();
        List<String> makingProductList = ctx.read<GlobalDataCubit>().loginModel?.user?.makingProductList ?? [];
        if (makingProductList.where((e) => e == event.request.gender!.categories!.first.name).length == 0) {
          makingProductList.add(event.request.gender!.categories!.first.name ?? '');
          String list = makingProductList.where((e) => e.trim().isNotEmpty).toList().join(',');
          data.fields.add(MapEntry('makingProductList', list));
          await dio
              .put(
                "${ApiUrls.storeProfile}${ctx.read<GlobalDataCubit>().loginModel!.user!.storeId}",
                data: data,
              )
              .whenComplete(() => BlocProvider.of<ProfileBloc>(ctx).add(StoreDetailsEvent(context: ctx)));
        }
      }

      QuickOrderSetupProductAddResponse res = QuickOrderSetupProductAddResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupAddMeasurementResponse?>?> addAdminMeasurements(
      QuickOrderSetupAddMeasurementEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddmeasurment,
        bodyData: json.encode(event.request),
      );

      QuickOrderSetupAddMeasurementResponse res = QuickOrderSetupAddMeasurementResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupAddButtonResponse?>?> addAdminButton(QuickOrderSetupAddButtonEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddButton,
        bodyData: json.encode(event.request),
      );

      QuickOrderSetupAddButtonResponse res = QuickOrderSetupAddButtonResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupAddButtonHoleResponse?>?> addAdminButtonHole(
      QuickOrderSetupAddButtonHoleEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddButtonHole,
        bodyData: json.encode(event.request),
      );

      QuickOrderSetupAddButtonHoleResponse res = QuickOrderSetupAddButtonHoleResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupAddButtonThreadResponse?>?> addAdminButtonThread(
      QuickOrderSetupAddButtonThreadEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddButtonThread,
        bodyData: json.encode(event.request),
      );

      QuickOrderSetupAddButtonThreadResponse res = QuickOrderSetupAddButtonThreadResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<EmbroideryThreadColorResponse?>?> addEmbroideryThreadColor(EmbroideryThreadColorEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddEmbroideryThreadColor,
        bodyData: json.encode(event.request),
      );

      EmbroideryThreadColorResponse res = EmbroideryThreadColorResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<EmbroideryFontResponse?>?> addEmbroideryFont(EmbroideryFontEvent event) async {
    try {
      var response = await dio.post(
        ApiUrls.quickOrderSetupAddFont,
        bodyData: json.encode(event.request),
      );

      EmbroideryFontResponse res = EmbroideryFontResponse.fromJson(response.data);
      return ApiResult.success(res);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<Map<String, dynamic>>> uploadImage({
    bool isProduct = true,
    bool isSubProduct = false,
    String file = '',
    bool isFront = true,
  }) async {
    try {
      FormData data = FormData();
      data.files.add(MapEntry(
          isProduct && !isSubProduct
              ? 'adminProductPhoto'
              : !isProduct && isSubProduct
                  ? 'adminSubproductPhoto'
                  : !isProduct && !isSubProduct
                      ? 'adminStylePhoto'
                      : 'unKnown',
          await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));
      final response = await dio.post(ApiUrls.quickOrderSetupUploadProductImages, bodyData: data);
      if (isProduct && !isSubProduct) {
        return ApiResult.success({
          'isProduct': true,
          'isSubProduct': false,
          'imageUrl': response.data['adminProductSubproduct'][0]['adminProductPhoto'][0][0]
        });
      } else if (!isProduct && isSubProduct) {
        return ApiResult.success({
          'isProduct': false,
          'isSubProduct': true,
          'imageUrl': response.data['adminProductSubproduct'][0]['adminSubproductPhoto'][0][0]
        });
      } else {
        return ApiResult.success({
          'isProduct': false,
          'isSubProduct': false,
          'imageUrl': response.data['adminProductSubproduct'][0]['adminStylePhoto'][0][0]
        });
      }
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupGetProductResponse>?>? getProduct(
      {String storeId = '', String gender = '', String cat = '', String style = '', bool ownFlag = false}) async {
    try {
      Map<String, dynamic> query = {};
      query['ownFlag'] = ownFlag;
      if (gender.isNotEmpty) {
        query['genderName'] = gender;
      }
      if (cat.isNotEmpty) {
        query['categoryName'] = cat;
      }
      if (style.isNotEmpty) {
        query['subCategoryName'] = style;
      }

      var response = await dio.get("${ApiUrls.quickORderSetupProductGet}$storeId", queryParameters: query);

      final QuickOrderSetupGetProductResponse result = QuickOrderSetupGetProductResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupGetProductResponse>?>? getAllOwnProduct(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickORderSetupProductGet}$storeId",
      );

      final QuickOrderSetupGetProductResponse result = QuickOrderSetupGetProductResponse.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<bool>> deleteProduct({String? id}) async {
    try {
      final response = await dio.delete("${ApiUrls.quickOrderSetupDeleteProduct}$id");
      print(response.data);
      return ApiResult.success(response.data['success']);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<String>?> uploadMeasurementImage(String file) async {
    try {
      FormData data = FormData();
      data.files.add(MapEntry(
          'adminMeasurmentphoto', await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));
      var response = await dio.post(ApiUrls.quickOrderSetupMeasurementImageUpload, bodyData: data);
      return ApiResult.success(response.data['adminMeasurmentphotos'][0]['adminMeasurmentphoto'][0][0]);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<Map<String, dynamic>>> uploadButtonImage(
      {bool isButton = true, bool isButtonHole = false, String file = ''}) async {
    try {
      FormData data = FormData();
      data.files.add(MapEntry(
          isButton
              ? 'adminButtonPthoto'
              : isButtonHole
                  ? 'adminButtonHolePthoto'
                  : !isButton && !isButtonHole
                      ? 'adminButtonThreadPthoto'
                      : 'unKnown',
          await MultipartFile.fromFile(file, contentType: MediaType('image', 'jpeg'))));
      final response = await dio.post(ApiUrls.quickOrderSetupButtonImageUpload, bodyData: data);
      if (isButton && !isButtonHole) {
        return ApiResult.success({
          'isButton': true,
          'isButtonHole': false,
          'imageUrl': response.data['superadminadminButtons'][0]['adminButtonPthoto'][0][0]
        });
      } else if (!isButton && isButtonHole) {
        return ApiResult.success({
          'isButton': false,
          'isButtonHole': true,
          'imageUrl': response.data['superadminadminButtons'][0]['adminButtonHolePthoto'][0][0]
        });
      } else {
        return ApiResult.success({
          'isButton': false,
          'isButtonHole': false,
          'imageUrl': response.data['superadminadminButtons'][0]['adminButtonThreadPthoto'][0][0]
        });
      }
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupGetMeasurement?>?> getMeasurements(
      {String storeId = '', String gender = '', String cat = '', bool ownFlag = false}) async {
    try {
      Map<String, dynamic> query = {};
      query['ownFlag'] = ownFlag;
      if (gender.isNotEmpty) {
        query['gender'] = gender;
      }
      if (cat.isNotEmpty) {
        query['categoriename'] = cat;
      }

      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetMeasurments}${storeId}",
        queryParameters: query,
      );

      final QuickOrderSetupGetMeasurement result = QuickOrderSetupGetMeasurement.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtons?>?> getButtons(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtons}/$storeId",
      );

      final QuickOrderSetupOwnButtons result = QuickOrderSetupOwnButtons.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtonHoles?>?> getButtonHoles(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtonHoles}/$storeId",
      );

      final QuickOrderSetupOwnButtonHoles result = QuickOrderSetupOwnButtonHoles.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<QuickOrderSetupOwnButtonThread?>?> getButtonThreads(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnButtonThreads}/$storeId",
      );

      final QuickOrderSetupOwnButtonThread result = QuickOrderSetupOwnButtonThread.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<EmbroideryOwnFont?>?> getFonts(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetownFontsList}/$storeId",
      );

      final EmbroideryOwnFont result = EmbroideryOwnFont.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }

  Future<ApiResult<EmbroideryThreadOwn?>?> getFontThreadColors(String storeId) async {
    try {
      var response = await dio.get(
        "${ApiUrls.quickOrderSetupGetOwnEmbroideryThreadColor}/$storeId",
      );

      final EmbroideryThreadOwn result = EmbroideryThreadOwn.fromJson(response.data);
      return ApiResult.success(result);
    } on DioException catch (e) {
      log("$e");
      if (e.response?.statusCode == 500) {
        return ApiResult.failure(NetworkExceptions.internalServerError());
      } else if (e.response?.statusCode == 404) {
        return ApiResult.failure(
            NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
      } else {
        return ApiResult.failure(NetworkExceptions.badRequest());
      }
    }
  }
}
