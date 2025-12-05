class DeleteWorkerModel {
  bool? success;
  String? message;

  DeleteWorkerModel({
    this.success,
    this.message,
  });

  DeleteWorkerModel copyWith({
    bool? success,
    String? message,
  }) {
    return DeleteWorkerModel(
      success: success ?? this.success,
      message: message ?? this.message,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }

  factory DeleteWorkerModel.fromJson(Map<String, dynamic> json) {
    return DeleteWorkerModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }

  @override
  String toString() => "DeleteWorkerModel(success: $success,message: $message)";

  @override
  int get hashCode => Object.hash(success, message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeleteWorkerModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message;
}
