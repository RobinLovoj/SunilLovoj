// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class CompleteProfileState extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;
  final ProfileModel? personalProfileCompleteDataMode;
  CompleteProfileState({
    this.apiStatusEnum,
    this.personalProfileCompleteDataMode,
  });

  CompleteProfileState copyWith({
    ApiStatusEnum? apiStatusEnum,
    ProfileModel? personalProfileCompleteDataMode,
  }) {
    return CompleteProfileState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      personalProfileCompleteDataMode: personalProfileCompleteDataMode ??
          this.personalProfileCompleteDataMode,
    );
  }
}
