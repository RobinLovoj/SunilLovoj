// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/change_password_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class ChangePasswordState extends ProfileState {}

class ChangePasswordDataState extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;
  final ChangePasswordModel? changePasswordModel;
  ChangePasswordDataState({
    this.apiStatusEnum,
    this.changePasswordModel,
  });

  ChangePasswordDataState copyWith({
    ApiStatusEnum? apiStatusEnum,
    ChangePasswordModel? changePasswordModel,
  }) {
    return ChangePasswordDataState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      changePasswordModel: changePasswordModel ?? this.changePasswordModel,
    );
  }
}
