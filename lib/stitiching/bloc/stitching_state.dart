import 'package:equatable/equatable.dart';
import 'package:lovoj/stitiching/model/stitching_accept_model.dart';
import 'package:lovoj/stitiching/model/stitching_alteration_response_model.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/model/stitching_orders_model.dart';

class StitchingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StitchingLoadingState extends StitchingState {}

class StitchingLoadingMoreState extends StitchingState {}

class StitchingToggleLoadingState extends StitchingState {}

class StitchingGetAvailableState extends StitchingState {
  final StitchingAvailableModel data;

  StitchingGetAvailableState({required this.data});
}

class StitchingToggleState extends StitchingState {
  final StitchingAcceptModel res;
  StitchingToggleState({required this.res});
}

class StitchingInProgressOrdersState extends StitchingState {
  final StitchingOrdersModel stOrders;
  StitchingInProgressOrdersState({required this.stOrders});
}

class StitchingCompleteOrdersState extends StitchingState {
  final StitchingOrdersModel stOrders;
  StitchingCompleteOrdersState({required this.stOrders});
}

class StitchingAlterationAllTaskState extends StitchingState {
  final StitchingAlterationResponseModel allAlterationTaskData;
  StitchingAlterationAllTaskState({required this.allAlterationTaskData});
}
