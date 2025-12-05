class FactoryProfileModel {
  bool? success;
  bool? profileSignatureStatus;
  String? message;
  String? imageUrl;

  FactoryProfileModel({
    this.success,
    this.profileSignatureStatus,
    this.message,
    this.imageUrl,
  });

  FactoryProfileModel copyWith({
    bool? success,
    bool? profileSignatureStatus,
    String? message,
    String? imageUrl,
  }) {
    return FactoryProfileModel(
      success: success ?? this.success,
      profileSignatureStatus:
          profileSignatureStatus ?? this.profileSignatureStatus,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'profileSignatureStatus': profileSignatureStatus,
      'message': message,
      'imageUrl': imageUrl,
    };
  }

  factory FactoryProfileModel.fromJson(Map<String, dynamic> json) {
    return FactoryProfileModel(
      success: json['success'] as bool?,
      profileSignatureStatus: json['profileSignatureStatus'] as bool?,
      message: json['message'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  @override
  String toString() =>
      "FactoryProfileModel(success: $success,profileSignatureStatus: $profileSignatureStatus,message: $message,imageUrl: $imageUrl)";

  @override
  int get hashCode =>
      Object.hash(success, profileSignatureStatus, message, imageUrl);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FactoryProfileModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          profileSignatureStatus == other.profileSignatureStatus &&
          message == other.message &&
          imageUrl == other.imageUrl;
}
