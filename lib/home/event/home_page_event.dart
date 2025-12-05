import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class HomeEvent {}

class HomePageEvent extends HomeEvent implements EquatableMixin {
  final String? storeType;
  final int? page;
  final String? userId;
  final bool? pagination;
  final bool isPageFinish;
  final bool? loading;
  final bool? isSearchEvent;
  final bool? isPullToRefresh;
  final bool isAdmin;

  HomePageEvent(
      {this.page = 1,
      this.storeType,
      this.isPageFinish = false,
      this.loading = false,
      this.isSearchEvent,
      this.isPullToRefresh,
      this.pagination = false,
      required this.userId,
      this.isAdmin = true});

  HomePageEvent copyWith({
    String? storeType,
    BuildContext? context,
    String? token,
    bool? isPullToRefresh,
    bool? pagination,
    bool? isAdmin,
  }) =>
      HomePageEvent(
        userId: userId,
        isSearchEvent: isSearchEvent ?? this.isSearchEvent,
        isPageFinish: isPageFinish,
        storeType: storeType ?? this.storeType,
        isPullToRefresh: this.isPullToRefresh,
        pagination: pagination ?? this.pagination,
        isAdmin: isAdmin ?? this.isAdmin,
      );

  @override
  List<Object> get props => [];

  @override
  bool? get stringify => true;
}

class HomeLoadingEvent extends HomeEvent {}

class HomeBannerGetEvent extends HomeEvent {
  final bool isAdmin;
  HomeBannerGetEvent({required this.isAdmin});
}

class HomePageSearchEvent extends HomeEvent {
  final String? storeNumber;
  final String? name;
  final String? storeType;

  HomePageSearchEvent({
    this.storeNumber,
    this.name,
    this.storeType,
  });

  HomePageSearchEvent copyWith({
    String? storeNumber,
    String? name,
    String? storeType,
  }) {
    return HomePageSearchEvent(
      storeNumber: storeNumber ?? this.storeNumber,
      name: name ?? this.name,
      storeType: storeType ?? this.storeType,
    );
  }
}

class HomePageLikeDislikeEvent extends HomeEvent {
  final bool? isLike;
  final BuildContext? context;
  final String? token;
  final String? id;
  final String? storeId;
  HomePageLikeDislikeEvent({
    this.isLike,
    this.context,
    this.token,
    this.id,
    this.storeId,
  });

  HomePageLikeDislikeEvent copyWith({
    bool? isLike,
    BuildContext? context,
    String? token,
    String? id,
    String? storeId,
  }) {
    return HomePageLikeDislikeEvent(
      isLike: isLike ?? this.isLike,
      context: context ?? this.context,
      token: token ?? this.token,
      id: id ?? this.id,
      storeId: storeId ?? this.storeId,
    );
  }
}

class HomePageRatingEvent extends HomeEvent {
  final BuildContext? context;
  final String? token;
  final String? id;
  final String? comment;
  final bool? isForUpdate;
  final double? rating;
  HomePageRatingEvent({
    this.context,
    this.token,
    this.id,
    this.comment,
    this.rating,
    this.isForUpdate,
  });

  HomePageRatingEvent copyWith({
    BuildContext? context,
    String? token,
    String? id,
    String? comment,
    double? rating,
    bool? isForUpdate,
  }) {
    return HomePageRatingEvent(
      isForUpdate: isForUpdate ?? this.isForUpdate,
      context: context ?? this.context,
      token: token ?? this.token,
      id: id ?? this.id,
      comment: comment ?? this.comment,
      rating: rating ?? this.rating,
    );
  }
}

class HomePageLoadMoreEvent extends HomeEvent {
  final String? storeType;
  final int? page;
  final String? userId;
  final bool isAdmin;

  HomePageLoadMoreEvent({
    this.storeType,
    this.page,
    this.userId,
    required this.isAdmin,
  });

  HomePageLoadMoreEvent copyWith({
    String? storeType,
    int? page,
    String? userId,
    bool? isAdmin,
  }) {
    return HomePageLoadMoreEvent(
      storeType: storeType ?? this.storeType,
      page: page ?? this.page,
      userId: userId ?? this.userId,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}
