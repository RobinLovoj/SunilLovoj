class ChangePasswordModel {
  bool? success;
  String? message;

  ChangePasswordModel({
    this.success,
    this.message,
  });

  ChangePasswordModel copyWith({
    bool? success,
    String? message,
  }) {
    return ChangePasswordModel(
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

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }

  @override
  String toString() =>
      "ChangePasswordModel(success: $success,message: $message)";

  @override
  int get hashCode => Object.hash(success, message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChangePasswordModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message;
}
