// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../event/auth_bloc_event.dart';

@immutable
class LoginEvent extends AuthBlocEvent implements EquatableMixin {
  final String? role;
  final String? password;
  final String? email;
  final BuildContext? context;
  final String? fcmToken;
  final String? storeId;
  final String? storeType;
  final bool? withOtp;

  const LoginEvent({
    this.role,
    this.password,
    this.email,
    this.context,
    this.fcmToken,
    this.storeId,
    this.storeType,
    this.withOtp,
  });

  LoginEvent copyWith({
    String? role,
    String? password,
    String? email,
    BuildContext? context,
    String? fcmToken,
    String? storeId,
    String? storeType,
  }) =>
      LoginEvent(
        role: role ?? this.role,
        password: password ?? this.password,
        email: email ?? this.email,
        context: context ?? this.context,
        fcmToken: fcmToken ?? this.fcmToken,
        storeId: storeId ?? this.storeId,
        storeType: storeType ?? this.storeType,
      );

  @override
  List<Object> get props => [
        role ?? '',
        password ?? '',
        email ?? '',
        context ?? BuildContext,
        fcmToken ?? '',
      ];
}

class RemoveAccountEvent extends AuthBlocEvent {
  final BuildContext context;

  RemoveAccountEvent({required this.context});

  RemoveAccountEvent copyWith({
    BuildContext? context,
  }) {
    return RemoveAccountEvent(
      context: context ?? this.context,
    );
  }
}

class LoginWithOtpEvent extends AuthBlocEvent {
  final String email;
  final String otp;
  final String role;
  final String? storeType;
  final BuildContext context;
  final String? stylistType;
  final String? stylistLocation;
  final String? stylistFullAddress;
  LoginWithOtpEvent({
    required this.email,
    required this.otp,
    required this.role,
    required this.context,
    required this.storeType,
    required this.stylistType,
    required this.stylistLocation,
    required this.stylistFullAddress,
  });
}
