import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_fabric_show_result.dart';

import 'find_fabric_fabric_home_model.dart';

class FindFabricHomeModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  FindFabricShowingResults? showingResults;
  List<FindFabricFabrics>? fabrics;

  FindFabricHomeModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.fabrics,
  });

  FindFabricHomeModel copyWith({
    bool? success,
    String? message,
    int? totalCount,
    int? page,
    FindFabricShowingResults? showingResults,
    List<FindFabricFabrics>? fabrics,
  }) {
    return FindFabricHomeModel(
      success: success ?? this.success,
      message: message ?? this.message,
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      showingResults: showingResults ?? this.showingResults,
      fabrics: fabrics ?? this.fabrics,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'totalCount': totalCount,
      'page': page,
      'showingResults': showingResults,
      'fabrics': fabrics,
    };
  }

  factory FindFabricHomeModel.fromJson(Map<String, dynamic> json) {
    return FindFabricHomeModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      totalCount: json['totalCount'] as int?,
      page: json['page'] as int?,
      showingResults: json['showingResults'] == null
          ? null
          : FindFabricShowingResults.fromJson(
              json['showingResults'] as Map<String, dynamic>),
      fabrics: (json['fabrics'] as List<dynamic>?)
          ?.map((e) => FindFabricFabrics.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  String toString() =>
      "FindFabricHomeModel(success: $success,message: $message,totalCount: $totalCount,page: $page,showingResults: $showingResults,fabrics: $fabrics)";

  @override
  int get hashCode =>
      Object.hash(success, message, totalCount, page, showingResults, fabrics);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FindFabricHomeModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          totalCount == other.totalCount &&
          page == other.page &&
          showingResults == other.showingResults &&
          fabrics == other.fabrics;
}
