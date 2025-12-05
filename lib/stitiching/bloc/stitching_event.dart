import 'package:equatable/equatable.dart';
import 'package:lovoj/stitiching/model/stitiching_toggle_model.dart';

class StitchingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StitchingGetAvailableTaskEvet extends StitchingEvent {
  final int page;

  StitchingGetAvailableTaskEvet({required this.page});
}

class StitchingToggleEvent extends StitchingEvent {
  final StitchingToggleModel toggle;
  final String id;
  final String productId;

  StitchingToggleEvent({required this.toggle, required this.id, required this.productId});
}


class StitchingrInProgresdOrdersEvent extends StitchingEvent {
  final bool status;
  final int page;
  StitchingrInProgresdOrdersEvent({
    required this.status,
    required this.page,
  });
}

class StitchingCompleteOrdersEvent extends StitchingEvent {
  final bool status;
  final int page;
  StitchingCompleteOrdersEvent({
    required this.status,
    required this.page,
  });
}
class StitchingAlterationGetAllTaskEvent extends StitchingEvent {
  final int page;
  StitchingAlterationGetAllTaskEvent({required this.page});
}
