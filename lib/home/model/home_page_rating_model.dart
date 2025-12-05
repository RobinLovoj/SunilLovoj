import 'store_rating.dart';

class HomePageRatingModel {
  bool? success;
  String? message;
  StoreRating? storeRating;

  HomePageRatingModel({
    this.success,
    this.message,
    this.storeRating,
  });

  HomePageRatingModel copyWith({
    bool? success,
    String? message,
    StoreRating? storeRating,
  }) {
    return HomePageRatingModel(
      success: success ?? this.success,
      message: message ?? this.message,
      storeRating: storeRating ?? this.storeRating,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'storeRating': storeRating,
    };
  }

  factory HomePageRatingModel.fromJson(Map<String, dynamic> json) {
    return HomePageRatingModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      storeRating: json['storeRating'] == null
          ? null
          : StoreRating.fromJson(json['storeRating'] as Map<String, dynamic>),
    );
  }

  @override
  String toString() =>
      "HomePageRatingModel(success: $success,message: $message,storeRating: $storeRating)";

  @override
  int get hashCode => Object.hash(success, message, storeRating);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomePageRatingModel &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          storeRating == other.storeRating;
}
