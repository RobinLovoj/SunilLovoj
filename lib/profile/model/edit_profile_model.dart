class EditProfileModel {
  bool? success;
  // bool? profilePhotoStatus;
  String? message;
  String? imageUrl;

  EditProfileModel({
    this.success,
    // this.profilePhotoStatus,
    this.message,
    this.imageUrl,
  });

  EditProfileModel copyWith({
    bool? success,
    // bool? profilePhotoStatus,
    String? message,
    String? imageUrl,
  }) {
    return EditProfileModel(
      success: success ?? this.success,
      // profilePhotoStatus: profilePhotoStatus ?? this.profilePhotoStatus,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      // 'profilePhotoStatus': profilePhotoStatus,
      'message': message,
      'imageUrl': imageUrl,
    };
  }

  factory EditProfileModel.fromJson(Map<String, dynamic> json) {
    return EditProfileModel(
      success: json['success'] as bool?,
      // profilePhotoStatus: json['profilePhotoStatus'] as bool?,
      message: json['message'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  @override
  String toString() =>
      "EditProfileModel(success: $success,message: $message,imageUrl: $imageUrl)";
  // "EditProfileModel(success: $success,profilePhotoStatus: $profilePhotoStatus,message: $message,imageUrl: $imageUrl)";

  @override
  int get hashCode => Object.hash(success, message, imageUrl);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditProfileModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          // profilePhotoStatus == other.profilePhotoStatus &&
          message == other.message &&
          imageUrl == other.imageUrl;
}
