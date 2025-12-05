// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lovoj/cutter/model/cutter_fabric_Search_model.dart';
import 'package:lovoj/cutter/model/cutter_inprogress_model.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/cutter/model/cutter_status_response_model.dart';
import 'package:lovoj/cutter/model/cutter_toggle_reponse.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class CutterState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Loading States
class CutterLoadingState extends CutterState {}

class CutterLoadingMoreState extends CutterState {}

class CutterTogglingState extends CutterState {}

// Trigger Events

class CutterGetInProgroessOrCompledState extends CutterState {
  final CutterOrdersModel orders;

  CutterGetInProgroessOrCompledState({required this.orders});

  CutterGetInProgroessOrCompledState copyWith({
    CutterOrdersModel? orders,
  }) {
    return CutterGetInProgroessOrCompledState(
      orders: orders ?? this.orders,
    );
  }
}

class CutterGetAllTaskState extends CutterState {
  final CutterResponseModel allTaskData;

  CutterGetAllTaskState({required this.allTaskData});
}

class CutterToggledState extends CutterState {
  final CutterToggleResponseModel res;
  CutterToggledState({required this.res});
}

class CutterFabricSearchState extends CutterState {}

class FabricDashNumState extends CutterState {
  final ApiStatusEnum? apiStatusEnum;

  final CutterSearchFabric? findFabricSearchProductModel;
  FabricDashNumState({
    this.apiStatusEnum,
    this.findFabricSearchProductModel,
  });
}

class CutterStatusState extends CutterState {
  final CutterStatusResponseModel? cutterStatusModel;
  CutterStatusState({this.cutterStatusModel});
}
