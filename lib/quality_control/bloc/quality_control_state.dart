import 'package:equatable/equatable.dart';
import 'package:lovoj/quality_control/model/qc_alteration_mode.dart';
import 'package:lovoj/quality_control/model/qc_ongoing_model.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_response.dart';
import 'package:lovoj/quality_control/model/qc_toggle_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';

class QcState extends Equatable {
  @override
  List<Object?> get props => [];
}

class QcLoadingState extends QcState {}

class QcLoadingMoreState extends QcState {}

class QcToggleLoadingingState extends QcState {}

class QcGetNotAssingedTaskState extends QcState {
  final QualityControlTaskResponseModel allTaskData;
  QcGetNotAssingedTaskState({required this.allTaskData});
}

class QCToggledState extends QcState {
  final QCToggleResponseModel res;
  QCToggledState({required this.res});
}

class QcInProgressOrdersState extends QcState {
  final QCOrdersModel stOrders;
  QcInProgressOrdersState({required this.stOrders});
}

class QcCompleteOrdersState extends QcState {
  final QCOrdersModel stOrders;
  QcCompleteOrdersState({required this.stOrders});
}

class QcPassFailState extends QcState {
  final QcPassFailResponse res;
  QcPassFailState({required this.res});
}

class QCAlterationAllTaskState extends QcState {
  final QCAlterationResponseModel allAlterationTaskData;
  QCAlterationAllTaskState({required this.allAlterationTaskData});
}
