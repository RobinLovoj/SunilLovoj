import 'package:equatable/equatable.dart';

import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class WorkerState extends Equatable {
  ApiStatusEnum? apiStatusEnum;
  WorkerState({this.apiStatusEnum});

  @override
  List<Object?> get props => [];
}

class WorkerInitial extends WorkerState {
  @override
  List<Object?> get props => [];
}
