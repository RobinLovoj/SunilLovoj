// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/personal_profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class PersonalProfileState extends ProfileState {
  final PersonalProfileModel? personalProfileModel;
  final ApiStatusEnum? apiStatusEnum;
  PersonalProfileState({
    this.personalProfileModel,
    this.apiStatusEnum,
  });

  PersonalProfileState copyWith({
    PersonalProfileModel? personalProfileModel,
    ApiStatusEnum? apiStatusEnum,
  }) {
    return PersonalProfileState(
      personalProfileModel: personalProfileModel ?? this.personalProfileModel,
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}
