class CheckMailModel {
  bool? success;
  String? message;

  CheckMailModel({
    this.success,
    this.message,
  });

  CheckMailModel copyWith({
    bool? success,
    String? message,
  }) {
    return CheckMailModel(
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

  factory CheckMailModel.fromJson(Map<String, dynamic> json) {
    return CheckMailModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }

  @override
  String toString() => "CheckMailModel(success: $success,message: $message)";

  @override
  int get hashCode => Object.hash(success, message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CheckMailModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message;
}
