import 'package:equatable/equatable.dart';
import 'package:lovoj/master_tailor/model/maste_tailor_accept_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_alteration_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_orders_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_task_response_model.dart';

class MasterTailorState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MasterTailorLoadingState extends MasterTailorState {}

class MasterLoadingMoreState extends MasterTailorState {}

class MasterTailorToggleLoadingingState extends MasterTailorState {}
class MTScanAgainLoadingingState extends MasterTailorState {}


class MasterTailorAllTaskState extends MasterTailorState {
  final MasterTaskResponseModel allTaskData;
  MasterTailorAllTaskState({required this.allTaskData});
}

class MasterTailorInProgressOrdersState extends MasterTailorState {
  final MasterTailorOrdersModel mTOrders;
  MasterTailorInProgressOrdersState({required this.mTOrders});
}

class MasterTailorCompleteOrdersState extends MasterTailorState {
  final MasterTailorOrdersModel mTOrders;
  MasterTailorCompleteOrdersState({required this.mTOrders});
}

class MasterTailorQrCodeScanState extends MasterTailorState {
  final Productqr productDetails;
  MasterTailorQrCodeScanState({required this.productDetails});
}

class MasterTailorQrCodeScanLoadingState extends MasterTailorState {}

class MasterTailorQrCodeScanErrorState extends MasterTailorState {
  final String error;
  MasterTailorQrCodeScanErrorState({required this.error});
}

class MasterTailorToggleState extends MasterTailorState {
  final MasterTailorAcceptModel res;
  MasterTailorToggleState({required this.res});
}

// Alteration State
class MasterAlterationAllTaskState extends MasterTailorState {
  final MasterTailorAlterationResponseModel allAlterationTaskData;
  MasterAlterationAllTaskState({required this.allAlterationTaskData});
}


class MasterTailorSearchByPidLoadingState extends MasterTailorState {}

class MasterTailorSearchByPidState extends MasterTailorState {
  final Productqr productDetails;
  MasterTailorSearchByPidState({required this.productDetails});
}

class MasterTailorSearchByPidErrorState extends MasterTailorState {
  final String error;
  MasterTailorSearchByPidErrorState({required this.error});
}
