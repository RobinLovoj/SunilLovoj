import 'package:lovoj/worker/listed_user/model/listed_worker_model.dart';
import 'package:lovoj/worker/state/worker_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class ListedWorkerState extends WorkerState {
  final ListedWorkerModel? listedWorkerModel;
  final ApiStatusEnum? apiResult;
  ListedWorkerState({
    this.listedWorkerModel,
    this.apiResult,
  });

  @override
  List<Object?> get props => [apiResult, listedWorkerModel];

  ListedWorkerState copyWith({
    ListedWorkerModel? listedWorkerModel,
    ApiStatusEnum? apiResult,
  }) {
    return ListedWorkerState(
      listedWorkerModel: listedWorkerModel ?? this.listedWorkerModel,
      apiResult: apiResult ?? this.apiResult,
    );
  }
}
