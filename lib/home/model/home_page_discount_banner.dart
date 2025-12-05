import 'package:equatable/equatable.dart';
import 'home_discount.dart';

class HomePageDiscountBannerModel with EquatableMixin {
  bool? success;
  String? message;
  List<HomeDiscount>? homeDiscount;

  HomePageDiscountBannerModel({
    this.success,
    this.message,
    this.homeDiscount,
  });

  @override
  List<Object?> get props => [success, message, homeDiscount];

  HomePageDiscountBannerModel copyWith({
    bool? success,
    String? message,
    List<HomeDiscount>? homeDiscount,
  }) {
    return HomePageDiscountBannerModel(
      success: success ?? this.success,
      message: message ?? this.message,
      homeDiscount: homeDiscount ?? this.homeDiscount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'homeDiscount': homeDiscount,
    };
  }

  factory HomePageDiscountBannerModel.fromJson(Map<String, dynamic> json) {
    return HomePageDiscountBannerModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      homeDiscount: (json['homeDiscount'] as List<dynamic>?)
          ?.map((e) => HomeDiscount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
