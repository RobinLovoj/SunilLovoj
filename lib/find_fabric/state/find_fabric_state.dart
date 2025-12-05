import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_fabric_home_model.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';
import '../../root/api_status_enum/api_status_enum.dart';

@immutable
class FindFabricHomeState extends Equatable {
  final String? storeType;
  final ApiStatusEnum? apiStatusEnum;
  final FindFabricHomeModel? findHomePageModel;
  const FindFabricHomeState({
    this.storeType,
    this.findHomePageModel,
    this.apiStatusEnum,
  });

  FindFabricHomeState copyWith({
    String? storeType,
    FindFabricHomeModel? homePageModel,
    ApiStatusEnum? apiStatusEnum,
  }) =>
      FindFabricHomeState(
        storeType: storeType ?? this.storeType,
        findHomePageModel: homePageModel ?? this.findHomePageModel,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      );

  @override
  List<Object> get props => [storeType ?? '', findHomePageModel ?? FindFabricHomeModel(), apiStatusEnum ?? ApiStatusEnum.initial];

  @override
  bool? get stringify => true;
}

class FindFabricStoreDetailState extends FindFabricHomeState {
  final StoreModel store;

  FindFabricStoreDetailState({required this.store});
}

class FindFabricLoadingState extends FindFabricHomeState {}
