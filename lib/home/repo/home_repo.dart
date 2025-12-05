import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/home/model/home_page_discount_banner.dart';
import 'package:lovoj/home/model/home_page_like_model.dart';
import 'package:lovoj/home/model/home_page_model.dart';
import 'package:lovoj/home/model/home_page_rating_model.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class HomeRepo {
  // ignore: strict_raw_type
  final DioClient _dioClient;
  HomeRepo({
    required DioClient dioClient,
  }) : _dioClient = dioClient;

  Future<ApiResult<HomePageModel?>?>? homePage({
    required String storeType,
    required int? page,
    bool isAdmin = true,
  }) async {
    HomePageModel homeModel = HomePageModel();
    try {
      final response = await _dioClient.get(
        isAdmin ? '/auth/stores?search=$storeType&page=$page' : '/worker/stores?search=$storeType&page=$page',
      );

      homeModel = HomePageModel.fromJson(response.data);
      return ApiResult.success(homeModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<HomePageDiscountBannerModel?>?>? homeBanner({
    bool isAdmin = true,
  }) async {
    try {
      final response = await _dioClient.get(
        isAdmin ? ApiUrls.homeBanner : '/worker/discount',
      );

      final homeBannerModel = HomePageDiscountBannerModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(homeBannerModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<HomePageLikeModel?>?>? likeDislike({HomePageLikeDislikeEvent? homePageLikeDislikeEvent}) async {
    try {
      final response = await _dioClient.post(
        "${ApiUrls.homePageLike}${homePageLikeDislikeEvent?.id}",
      );

      final homeBannerModel = HomePageLikeModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(homeBannerModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<HomePageRatingModel?>?>? homePageRating({HomePageRatingEvent? homePageRatingEvent}) async {
    try {
      log('rrr${homePageRatingEvent?.isForUpdate}');
      final response = (homePageRatingEvent?.isForUpdate ?? false)
          ? await _dioClient.put(
              data: {
                "storeId": homePageRatingEvent?.id,
                "rating": homePageRatingEvent?.rating,
                "comment": homePageRatingEvent?.comment,
              },
              options: Options(headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ${homePageRatingEvent?.token?.replaceAll(':', '')}',
              }),
              ApiUrls.homePageRating,
            )
          : await _dioClient.post(
              bodyData: {
                "storeId": homePageRatingEvent?.id,
                "rating": homePageRatingEvent?.rating,
                "comment": homePageRatingEvent?.comment,
              },
              options: Options(headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ${homePageRatingEvent?.token?.replaceAll(':', '')}',
              }),
              ApiUrls.homePageRating,
            );

      final homeBannerModel = HomePageRatingModel.fromJson(response.data as Map<String, dynamic>);

      ReusableSnackbar(message: response.data['message']).showSnackMessage();

      return ApiResult.success(homeBannerModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }

  Future<ApiResult<HomePageModel?>?>? homeSearch({HomePageSearchEvent? homeSearchEvent}) async {
    try {
      Map<String, dynamic> query = {};
      if (homeSearchEvent?.name != null) {
        query['name'] = homeSearchEvent?.name;
      }
      if (homeSearchEvent?.storeNumber != null) {
        query['storeNumber'] = homeSearchEvent?.storeNumber;
      }
      final response = await _dioClient.get(
        '${ApiUrls.homePageSearch}${homeSearchEvent?.storeType}',
        queryParameters: query,
      );

      final homeBannerModel = HomePageModel.fromJson(response.data as Map<String, dynamic>);

      return ApiResult.success(homeBannerModel);
    } on DioException catch (e) {
      return ApiResult.failure(
          NetworkExceptions.notFound(e.response?.data['message'] ?? e.response?.data['error'] ?? 'Not Found'));
    }
  }
}
