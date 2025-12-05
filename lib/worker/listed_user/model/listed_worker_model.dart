import 'package:lovoj/worker/listed_user/model/worker.dart';

class ListedWorkerModel {
  bool? success;
  String? message;
  int? count;
  List<Workers>? workers;

  ListedWorkerModel({
    this.success,
    this.message,
    this.count,
    this.workers,
  });

  ListedWorkerModel copyWith({
    bool? success,
    String? message,
    int? count,
    List<Workers>? workers,
  }) {
    return ListedWorkerModel(
      success: success ?? this.success,
      message: message ?? this.message,
      count: count ?? this.count,
      workers: workers ?? this.workers,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'count': count,
      'workers': workers,
    };
  }

  factory ListedWorkerModel.fromJson(Map<String, dynamic> json) {
    return ListedWorkerModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      count: json['count'] as int?,
      workers: (json['workers'] as List<dynamic>?)
          ?.map((e) => Workers.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  String toString() =>
      "UserList(success: $success,message: $message,count: $count,workers: $workers)";

  @override
  int get hashCode => Object.hash(success, message, count, workers);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListedWorkerModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          count == other.count &&
          workers == other.workers;
}
