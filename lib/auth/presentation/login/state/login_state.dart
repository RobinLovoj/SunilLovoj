// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../root/api_status_enum/api_status_enum.dart';
import '../../../state/auth_bloc_state.dart';
import '../model/login_model.dart';

@immutable
class LoginState extends AuthBlocState implements EquatableMixin {
  final String? userType;
  final String? password;
  final String? email;
  final String? storeId;
  final User? user;
  final bool? isAuthorized;
  final ApiStatusEnum? apiStatusEnum;
  final LoginModel? loginModel;

  const LoginState({
    this.user,
    this.userType,
    this.password,
    this.email,
    this.storeId,
    this.apiStatusEnum,
    this.loginModel,
    this.isAuthorized,
  });

  LoginState copyWith({
    String? userType,
    String? password,
    String? email,
    User? user,
    String? storeId,
    LoginModel? loginModel,
    ApiStatusEnum? apiStatusEnum,
  }) =>
      LoginState(
        userType: userType ?? this.userType,
        password: password ?? this.password,
        email: email ?? this.email,
        storeId: storeId ?? this.storeId,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
        loginModel: loginModel ?? this.loginModel,
        user: user ?? this.user,
      );

  @override
  List<Object> get props => [userType ?? '', password ?? '', email ?? '', storeId ?? '', apiStatusEnum ?? ApiStatusEnum.initial];
}

class RemoveAccountState extends AuthBlocState {}
