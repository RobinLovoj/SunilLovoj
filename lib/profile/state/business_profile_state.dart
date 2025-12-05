// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/business_profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class BusinessProfileState extends ProfileState {
  final BusinessProfileModel? businessProfileModel;
  final ApiStatusEnum? apiStatusEnum;
  BusinessProfileState({
    this.businessProfileModel,
    this.apiStatusEnum,
  });

  BusinessProfileState copyWith({
    BusinessProfileModel? personalProfileModel,
    ApiStatusEnum? apiStatusEnum,
  }) {
    return BusinessProfileState(
      businessProfileModel: personalProfileModel ?? this.businessProfileModel,
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}
