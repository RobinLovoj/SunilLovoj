import 'package:lovoj/worker/add_worker/model/worker_signup_wotker_model.dart';

class WorkerSignUpModel {
  bool? success;
  String? message;
  WorkerSignUpWorkerModel? worker;

  WorkerSignUpModel({
    this.success,
    this.message,
    this.worker,
  });

  WorkerSignUpModel copyWith({
    bool? success,
    String? message,
    WorkerSignUpWorkerModel? worker,
  }) {
    return WorkerSignUpModel(
      success: success ?? this.success,
      message: message ?? this.message,
      worker: worker ?? this.worker,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'worker': worker,
    };
  }

  factory WorkerSignUpModel.fromJson(Map<String, dynamic> json) {
    return WorkerSignUpModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      worker: json['worker'] == null
          ? null
          : WorkerSignUpWorkerModel.fromJson(
              json['worker'] as Map<String, dynamic>),
    );
  }

  @override
  String toString() =>
      "WorkerSignUpModel(success: $success,message: $message,worker: $worker)";

  @override
  int get hashCode => Object.hash(success, message, worker);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerSignUpModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          worker == other.worker;
}
