// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../root/api_status_enum/api_status_enum.dart';
import '../../../state/auth_bloc_state.dart';

@immutable
class CheckMailState extends AuthBlocState implements EquatableMixin {
  final String? email;
  final BuildContext? context;
  final ApiStatusEnum? apiStatusEnum;

  const CheckMailState({
    this.apiStatusEnum,
    this.email,
    this.context,
  });

  CheckMailState copyWith({
    String? email,
    BuildContext? context,
    ApiStatusEnum? apiStatusEnum,
  }) =>
      CheckMailState(
        email: email ?? this.email,
        context: context ?? this.context,
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      );

  @override
  List<Object> get props => [
        email ?? '',
        context ?? BuildContext,
        apiStatusEnum ?? ApiStatusEnum.initial,
      ];
}
