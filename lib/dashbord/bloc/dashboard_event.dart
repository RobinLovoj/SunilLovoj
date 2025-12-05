import 'package:equatable/equatable.dart';

class DashboardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetDashboardDataEvent extends DashboardEvent {
  final String storeId;

  GetDashboardDataEvent({required this.storeId});

  @override
  List<Object?> get props => [storeId];
}
