import 'package:lovoj/home/model/home_page_showing_result.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class HomePageModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  HomePageShowingResults? showingResults;
  List<StoreModel>? stores;
  HomePageModel({
    this.success,
    this.message,
    this.totalCount,
    this.page = 1,
    this.showingResults,
    this.stores = const [],
  });

  HomePageModel copyWith({
    bool? success,
    String? message,
    int? totalCount,
    int? page,
    HomePageShowingResults? showingResults,
    List<StoreModel>? stores,
  }) {
    return HomePageModel(
      success: success ?? this.success,
      message: message ?? this.message,
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      showingResults: showingResults ?? this.showingResults,
      stores: stores ?? this.stores,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'totalCount': totalCount,
      'page': page,
      'showingResults': showingResults,
      'stores': stores,
    };
  }

  factory HomePageModel.fromJson(Map<dynamic, dynamic> json) {
    return HomePageModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      totalCount: json['totalCount'] as int?,
      page: json['page'] as int?,
      showingResults: json['showingResults'] == null ? null : HomePageShowingResults.fromJson(json['showingResults'] as Map<dynamic, dynamic>),
      stores: (json['stores'] as List<dynamic>?)?.map((e) => StoreModel.fromJson(e)).toList(),
    );
  }

  @override
  String toString() => "HomePageModel(success: $success,message: $message,totalCount: $totalCount,page: $page,showingResults: $showingResults,stores: $stores)";

  @override
  int get hashCode => Object.hash(success, message, totalCount, page, showingResults, stores);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomePageModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          totalCount == other.totalCount &&
          page == other.page &&
          showingResults == other.showingResults &&
          stores == other.stores;
}
