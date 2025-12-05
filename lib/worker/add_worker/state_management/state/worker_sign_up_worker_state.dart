import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/worker/add_worker/model/worker_signup_model.dart';
import 'package:lovoj/worker/state/worker_state.dart';

class WorkerSignUpLoadingState extends WorkerState {
  final ApiStatusEnum? apiStatusEnum;
  WorkerSignUpLoadingState({
    this.apiStatusEnum,
  });

  WorkerSignUpLoadingState copyWith({
    ApiStatusEnum? apiStatusEnum,
  }) {
    return WorkerSignUpLoadingState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}

class WorkerSignUpWorkerState extends WorkerState {
  final ApiStatusEnum? apiStatusEnum;
  final WorkerSignUpModel? workerSignUpModel;
  WorkerSignUpWorkerState({
    this.apiStatusEnum,
    this.workerSignUpModel,
  });
  @override
  List<Object?> get props => [];

  WorkerSignUpWorkerState copyWith({
    ApiStatusEnum? apiStatusEnum,
    WorkerSignUpModel? workerSignUpModel,
  }) {
    return WorkerSignUpWorkerState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      workerSignUpModel: workerSignUpModel ?? this.workerSignUpModel,
    );
  }
}
