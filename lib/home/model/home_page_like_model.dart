class HomePageLikeModel {
  bool? success;
  String? message;

  HomePageLikeModel({
    this.success,
    this.message,
  });

  HomePageLikeModel copyWith({
    bool? success,
    String? message,
  }) {
    return HomePageLikeModel(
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

  factory HomePageLikeModel.fromJson(Map<String, dynamic> json) {
    return HomePageLikeModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }

  @override
  String toString() => "HomePageLikeModel(success: $success,message: $message)";

  @override
  int get hashCode => Object.hash(success, message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomePageLikeModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message;
}
