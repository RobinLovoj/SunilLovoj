class UpdateEditProfileModel {
  bool? success;
  String? message;
  String? imageUrl;

  UpdateEditProfileModel({
    this.success,
    this.message,
    this.imageUrl,
  });

  UpdateEditProfileModel copyWith({
    bool? success,
    String? message,
    String? imageUrl,
  }) {
    return UpdateEditProfileModel(
      success: success ?? this.success,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'imageUrl': imageUrl,
    };
  }

  factory UpdateEditProfileModel.fromJson(Map<String, dynamic> json) {
    return UpdateEditProfileModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  @override
  String toString() =>
      "UpdateEditProfileModel(success: $success,message: $message,imageUrl: $imageUrl)";

  @override
  int get hashCode => Object.hash(success, message, imageUrl);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UpdateEditProfileModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          imageUrl == other.imageUrl;
}
