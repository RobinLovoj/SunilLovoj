// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../event/auth_bloc_event.dart';

@immutable
class UpdatePasswordEvent extends AuthBlocEvent implements EquatableMixin {
  final String? otp;
  final String? password;

  final BuildContext? context;

  const UpdatePasswordEvent({
    this.otp,
    this.password,
    this.context,
  });

  UpdatePasswordEvent copyWith({
    String? otp,
    String? password,
    BuildContext? context,
  }) =>
      UpdatePasswordEvent(
        password: password ?? this.password,
        otp: otp ?? this.otp,
        context: context ?? this.context,
      );

  @override
  List<Object> get props => [
        otp ?? '',
        password ?? '',
        context ?? BuildContext,
      ];
}
