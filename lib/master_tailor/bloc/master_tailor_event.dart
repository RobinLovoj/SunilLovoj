// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lovoj/master_tailor/model/master_tailor_toggle_model.dart';

class MasterTailorEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MasterTailorGetAllTaskEvent extends MasterTailorEvent {
  final int page;
  MasterTailorGetAllTaskEvent({
    required this.page,
  });
}

class MasterTailorInProgresdOrdersEvent extends MasterTailorEvent {
  final bool status;
  final int page;
  MasterTailorInProgresdOrdersEvent({
    required this.status,
    required this.page,
  });
}

class MasterTailorCompleteOrdersEvent extends MasterTailorEvent {
  final bool status;
  final int page;
  MasterTailorCompleteOrdersEvent({
    required this.status,
    required this.page,
  });
}

class MasterTailorQrCodeScanEvent extends MasterTailorEvent {
  final String id;
  MasterTailorQrCodeScanEvent({
    required this.id,
  });
}

class MasterTailorSearchByPidEvent extends MasterTailorEvent {
  final String pid;
  MasterTailorSearchByPidEvent({required this.pid});
}

class MasterTailorToggleEvent extends MasterTailorEvent {
  final MasterTailorToggleModel toggle;
  final String id;
  final String productId;
  MasterTailorToggleEvent({
    required this.toggle,
    required this.id,
    required this.productId,
  });

  MasterTailorToggleEvent copyWith({
    MasterTailorToggleModel? toggle,
    String? id,
    String? productId,
  }) {
    return MasterTailorToggleEvent(
      toggle: toggle ?? this.toggle,
      id: id ?? this.id,
      productId: productId ?? this.productId,
    );
  }
}

// Alteration Task Event

class MasterAlterationGetAllTaskEvent extends MasterTailorEvent {
  final int page;
  MasterAlterationGetAllTaskEvent({
    required this.page,
  });
}
