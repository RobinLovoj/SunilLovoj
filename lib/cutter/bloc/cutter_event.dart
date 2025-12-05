// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:lovoj/cutter/model/cutter_toggle_model.dart';

class CutterEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// class CutterGetTasksEvent extends CutterEvent {}
class CutterGetAllTasksEvent extends CutterEvent {
  final int page;

  CutterGetAllTasksEvent({
    required this.page,
  });
}

class CutterGetToggleEvent extends CutterEvent {
  final CutterToggleModel toggle;
  final String id;
  final String productId;
  CutterGetToggleEvent({
    required this.toggle,
    required this.id,
    required this.productId,
  });

  CutterGetToggleEvent copyWith({
    CutterToggleModel? toggle,
    String? id,
    String? productId,
  }) {
    return CutterGetToggleEvent(
      toggle: toggle ?? this.toggle,
      id: id ?? this.id,
      productId: productId ?? this.productId,
    );
  }
}

class FabricDashNumberEvent extends CutterEvent {
  final String dashNumber;

  FabricDashNumberEvent({
    required this.dashNumber,
  });
}

class CutterStatusEvent extends CutterEvent {
  final bool status;
  final int page;
  CutterStatusEvent({
    required this.status,
    required this.page,
  });
}

class CutterUpdateFabricEvent extends CutterEvent {
  final String dashNumber;
  final String roll;
  final String rollLength;
  final VoidCallback onSuccess;

  CutterUpdateFabricEvent({
    required this.dashNumber,
    required this.roll,
    required this.rollLength,
    required this.onSuccess,
  });
}
