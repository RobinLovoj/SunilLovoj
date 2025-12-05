// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:lovoj/cutter/model/cutter_toggle_model.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';

class QcEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class QcGetNotAssignedEvent extends QcEvent {
  final int page;
  QcGetNotAssignedEvent({
    required this.page,
  });
}

class QCGetToggleEvent extends QcEvent {
  final CutterToggleModel toggle;
  final String id;
  final String productId;
  QCGetToggleEvent({
    required this.toggle,
    required this.id,
    required this.productId,
  });

  QCGetToggleEvent copyWith({
    CutterToggleModel? toggle,
    String? id,
    String? productId,
  }) {
    return QCGetToggleEvent(
      toggle: toggle ?? this.toggle,
      id: id ?? this.id,
      productId: productId ?? this.productId,
    );
  }
}

class QCInProgresdOrdersEvent extends QcEvent {
  final bool status;
  final int page;
  QCInProgresdOrdersEvent({
    required this.status,
    required this.page,
  });
}

class QCCompleteOrdersEvent extends QcEvent {
  final bool status;
  final int page;
  QCCompleteOrdersEvent({
    required this.status,
    required this.page,
  });
}

class QCPassFailEvent extends QcEvent {
  final QcPassFailModel req;
  final VoidCallback onSucess;
  QCPassFailEvent({
    required this.req,
    required this.onSucess,
  });

  QCPassFailEvent copyWith({
    QcPassFailModel? req,
    VoidCallback? onSucess,
  }) {
    return QCPassFailEvent(
      req: req ?? this.req,
      onSucess: onSucess ?? this.onSucess,
    );
  }
}

class QCAlterationGetAllTaskEvent extends QcEvent {
  final int page;
  QCAlterationGetAllTaskEvent({required this.page});
}
