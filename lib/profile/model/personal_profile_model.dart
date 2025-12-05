import 'package:equatable/equatable.dart';
import 'personal_details.dart';

class PersonalProfileModel with EquatableMixin {
  bool? success;
  String? message;
  bool? personalProfileStatus;
  PersonalDetails? personalDetails;

  PersonalProfileModel({
    this.success,
    this.message,
    this.personalProfileStatus,
    this.personalDetails,
  });

  @override
  List<Object?> get props =>
      [success, message, personalProfileStatus, personalDetails];

  PersonalProfileModel copyWith({
    bool? success,
    String? message,
    bool? personalProfileStatus,
    PersonalDetails? personalDetails,
  }) {
    return PersonalProfileModel(
      success: success ?? this.success,
      message: message ?? this.message,
      personalProfileStatus:
          personalProfileStatus ?? this.personalProfileStatus,
      personalDetails: personalDetails ?? this.personalDetails,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'personalProfileStatus': personalProfileStatus,
      'personalDetails': personalDetails,
    };
  }

  factory PersonalProfileModel.fromJson(Map<String, dynamic> json) {
    return PersonalProfileModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      personalProfileStatus: json['personalProfileStatus'] as bool?,
      personalDetails: json['personalDetails'] == null
          ? null
          : PersonalDetails.fromJson(
              json['personalDetails'] as Map<String, dynamic>),
    );
  }
}
