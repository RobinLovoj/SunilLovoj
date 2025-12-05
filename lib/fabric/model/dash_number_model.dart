class CheckFabDashNumberModel {
  String? message;

  CheckFabDashNumberModel({
    this.message,
  });

  CheckFabDashNumberModel copyWith({
    String? message,
  }) {
    return CheckFabDashNumberModel(
      message: message ?? this.message,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }

  factory CheckFabDashNumberModel.fromJson(Map<String, dynamic> json) {
    return CheckFabDashNumberModel(
      message: json['message'] as String?,
    );
  }

  @override
  String toString() => "CheckFabDashNumberModel(message: $message)";

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CheckFabDashNumberModel &&
          runtimeType == other.runtimeType &&
          message == other.message;
}
