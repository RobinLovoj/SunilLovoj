class FactoryEmailModel {
  bool? success;
  String? message;
  bool? profileFactoryStatus;
  String? factoryEmail;

  FactoryEmailModel({
    this.success,
    this.message,
    this.profileFactoryStatus,
    this.factoryEmail,
  });

  FactoryEmailModel copyWith({
    bool? success,
    String? message,
    bool? profileFactoryStatus,
    String? factoryEmail,
  }) {
    return FactoryEmailModel(
      success: success ?? this.success,
      message: message ?? this.message,
      profileFactoryStatus: profileFactoryStatus ?? this.profileFactoryStatus,
      factoryEmail: factoryEmail ?? this.factoryEmail,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'profileFactoryStatus': profileFactoryStatus,
      'factoryEmail': factoryEmail,
    };
  }

  factory FactoryEmailModel.fromJson(Map<String, dynamic> json) {
    return FactoryEmailModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      profileFactoryStatus: json['profileFactoryStatus'] as bool?,
      factoryEmail: json['factoryEmail'] as String?,
    );
  }

  @override
  String toString() =>
      "FactoryEmailModel(success: $success,message: $message,profileFactoryStatus: $profileFactoryStatus,factoryEmail: $factoryEmail)";

  @override
  int get hashCode =>
      Object.hash(success, message, profileFactoryStatus, factoryEmail);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FactoryEmailModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          profileFactoryStatus == other.profileFactoryStatus &&
          factoryEmail == other.factoryEmail;
}
