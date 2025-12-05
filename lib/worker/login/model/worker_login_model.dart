import 'package:lovoj/worker/login/model/worker_worker_model.dart';

class WorkerLoginModel {
  String? token;
  WorkerWorkerModel? worker;

  WorkerLoginModel({
    this.token,
    this.worker,
  });

  WorkerLoginModel copyWith({
    String? token,
    WorkerWorkerModel? worker,
  }) {
    return WorkerLoginModel(
      token: token ?? this.token,
      worker: worker ?? this.worker,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'worker': worker,
    };
  }

  factory WorkerLoginModel.fromJson(Map<String, dynamic> json) {
    return WorkerLoginModel(
      token: json['token'] as String?,
      worker: json['worker'] == null
          ? null
          : WorkerWorkerModel.fromJson(json['worker'] as Map<String, dynamic>),
    );
  }

  @override
  String toString() => "WorkerLoginModel(token: $token,worker: $worker)";

  @override
  int get hashCode => Object.hash(token, worker);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerLoginModel &&
          runtimeType == other.runtimeType &&
          token == other.token &&
          worker == other.worker;
}
