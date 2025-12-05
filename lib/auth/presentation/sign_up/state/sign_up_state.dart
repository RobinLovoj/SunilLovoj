// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';

import '../../../../root/api_status_enum/api_status_enum.dart';
import '../../../state/auth_bloc_state.dart';

@immutable
class SignUpState extends AuthBlocState implements EquatableMixin {
  final String? userType;
  final String? password;
  final String? email;
  final String? storeId;
  final LoginModel? loginModel;

  final ApiStatusEnum? apiStatusEnum;

  const SignUpState({
    this.userType,
    this.password,
    this.email,
    this.storeId,
    this.apiStatusEnum,
    this.loginModel,
  });

  SignUpState copyWith({
    String? userType,
    String? password,
    String? email,
    String? storeId,
    ApiStatusEnum? apiStatusEnum,
  }) =>
      SignUpState(
        userType: userType ?? this.userType,
        password: password ?? this.password,
        email: email ?? this.email,
        storeId: storeId ?? this.storeId,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      );

  @override
  List<Object> get props => [
        userType ?? '',
        password ?? '',
        email ?? '',
        storeId ?? '',
        apiStatusEnum ?? ApiStatusEnum.initial
      ];
}
class SingingLoadingState extends AuthBlocState{}
