// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/home/model/home_page_model.dart';
import 'package:lovoj/home/model/home_page_discount_banner.dart';
import 'package:lovoj/home/model/home_page_like_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

abstract class HomePageDefaultState extends Equatable {
  const HomePageDefaultState();
}

class HomeInitialState extends HomePageDefaultState {
  @override
  List<Object?> get props => [];
}

@immutable
class HomePageState extends HomePageDefaultState {
  final String? storeType;
  final ApiStatusEnum? apiStatusEnum;
  final bool? isLike;
  final bool? isLoading;
  final HomePageModel? homePageModel;
  final HomePageLikeModel? homePageLikeMode;
  final int? stateTotalCount;
  final int? to;
  final int? currentPage;
  final bool? isSearchStore;
  final List<StoreModel>? store;
  final List<List<String>>? ratingList;

  const HomePageState(
      {this.storeType,
      this.homePageModel,
      this.isLoading = false,
      this.apiStatusEnum,
      this.isLike,
      this.isSearchStore,
      this.homePageLikeMode,
      this.stateTotalCount = 1,
      this.to = 1,
      this.store,
      this.currentPage,
      this.ratingList});

  HomePageState copyWith({
    String? storeType,
    HomePageModel? homePageModel,
    ApiStatusEnum? apiStatusEnum,
    bool? isLike,
    bool? isLoading,
    HomePageLikeModel? homePageLikeModel,
    int? stateTotalCount,
    List<StoreModel>? store,
    int? currentPage,
    int? to,
    bool? isSearchStore,
    List<List<String>>? ratingList,
  }) =>
      HomePageState(
        storeType: storeType ?? this.storeType,
        homePageModel: homePageModel ?? this.homePageModel,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
        homePageLikeMode: homePageLikeMode ?? this.homePageLikeMode,
        isLike: isLike ?? this.isLike,
        stateTotalCount: stateTotalCount ?? this.stateTotalCount,
        to: to ?? this.to,
        isLoading: isLoading ?? this.isLoading,
        store: store ?? this.store,
        currentPage: currentPage ?? this.currentPage,
        isSearchStore: isSearchStore ?? this.isSearchStore,
        ratingList: ratingList ?? this.ratingList,
      );

  @override
  List<Object> get props => [
        storeType ?? '',
        homePageModel ?? HomePageModel(),
        apiStatusEnum ?? ApiStatusEnum.initial
      ];

  @override
  bool? get stringify => true;
}

class HomePageSearchState extends HomePageDefaultState {
  final HomePageModel? homePageModel;
  final List<StoreModel>? searchStores;
  final bool? isLoading;
  final ApiStatusEnum? apiStatusEnum;

  const HomePageSearchState(
      {this.homePageModel,
      this.searchStores,
      this.isLoading,
      this.apiStatusEnum});

  @override
  List<Object> get props => [];

  @override
  bool? get stringify => true;
}

class HomeLoadingState extends HomePageDefaultState {
  @override
  List<Object?> get props => [];
}

class HomeBannerLoadingState extends HomePageDefaultState {
  @override
  List<Object?> get props => [];
}

class HomeBannerState extends HomePageDefaultState {
  final HomePageDiscountBannerModel? homePageDiscountBannerModel;
  final ApiStatusEnum? apiStatusEnum;
  HomeBannerState({
    this.homePageDiscountBannerModel,
    this.apiStatusEnum,
  });

  @override
  List<Object?> get props => [];
}

class HomePageLoadingState extends HomePageDefaultState {
  @override
  List<Object?> get props => [];
}
