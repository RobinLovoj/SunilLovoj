// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class AuthBlocEvent extends Equatable {
  const AuthBlocEvent();

  @override
  List<Object> get props => [];
}

@immutable
class UserSessionEvent extends AuthBlocEvent implements EquatableMixin {
  final bool? isAuthorized;
  final BuildContext? context;
  final String token;
  final String userType;
  const UserSessionEvent({
    this.isAuthorized,
    required this.context,
    required this.token,
    required this.userType,
  });

  UserSessionEvent copyWith({
    bool? isAuthorized,
    BuildContext? context,
    String? token,
    String? userType,
  }) =>
      UserSessionEvent(
        isAuthorized: isAuthorized ?? this.isAuthorized,
        context: context ?? this.context,
        token: token ?? this.token,
        userType: userType ?? this.userType,
      );

  @override
  List<Object> get props => [isAuthorized ?? false, context!];
}


