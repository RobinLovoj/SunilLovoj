// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../event/auth_bloc_event.dart';

@immutable
class ForgetPasswordEvent extends AuthBlocEvent implements EquatableMixin {
  final String? email;
  final BuildContext? context;

  const ForgetPasswordEvent({
    this.email,
    this.context,
  });

  ForgetPasswordEvent copyWith({
    String? email,
    BuildContext? context,
  }) =>
      ForgetPasswordEvent(
        email: email ?? this.email,
        context: context ?? this.context,
      );

  @override
  List<Object> get props => [
        email ?? '',
        context ?? BuildContext,
      ];
}
