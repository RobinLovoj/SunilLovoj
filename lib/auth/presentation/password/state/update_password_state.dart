// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../root/api_status_enum/api_status_enum.dart';
import '../../../state/auth_bloc_state.dart';

@immutable
class UpdatePasswordState extends AuthBlocState implements EquatableMixin {
  final String? email;

  final BuildContext? context;

  final ApiStatusEnum? apiStatusEnum;

  const UpdatePasswordState({
    this.email,
    this.context,
    this.apiStatusEnum,
  });

  UpdatePasswordState copyWith({
    BuildContext? context,
    ApiStatusEnum? apiStatusEnum,
    String? email,
  }) =>
      UpdatePasswordState(
        email: email ?? this.email,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
        context: context ?? this.context,
      );

  @override
  List<Object> get props =>
      [apiStatusEnum ?? ApiStatusEnum.initial, email ?? ''];
}
