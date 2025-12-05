// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/edit_profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class EditProfileLoadingState extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;
  EditProfileLoadingState({
    this.apiStatusEnum,
  });

  EditProfileLoadingState copyWith({
    ApiStatusEnum? apiStatusEnum,
  }) {
    return EditProfileLoadingState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}

class EditProfileDataState extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;
  final EditProfileModel? editProfileModel;
  EditProfileDataState({
    this.apiStatusEnum,
    this.editProfileModel,
  });

  EditProfileDataState copyWith({
    ApiStatusEnum? apiStatusEnum,
    EditProfileModel? editProfileModel,
  }) {
    return EditProfileDataState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      editProfileModel: editProfileModel ?? this.editProfileModel,
    );
  }
}
