// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../event/auth_bloc_event.dart';

@immutable
class SignUpEvent extends AuthBlocEvent implements EquatableMixin {
  final String? role;
  final String? password;
  final String? email;
  final String? number;
  final String? fullName;
  final BuildContext? context;
  final String? storeType;
  final String? otp;
  final String? countryCode;
  final String? stylistLocation;
  final String? stylistFullAddress;
  final String? stylistType;
  const SignUpEvent({
    this.role,
    this.password,
    this.email,
    this.number,
    this.fullName,
    this.context,
    this.storeType,
    this.otp,
    this.countryCode,
    this.stylistLocation,
    this.stylistFullAddress,
    this.stylistType,
  });

  SignUpEvent copyWith({
    String? role,
    String? password,
    String? email,
    String? number,
    String? fullName,
    BuildContext? context,
    String? storeType,
    String? otp,
    String? countryCode,
    String? stylistLocation,
    String? stylistFullAddress,
    String? stylistType,
  }) {
    return SignUpEvent(
      role: role ?? this.role,
      password: password ?? this.password,
      email: email ?? this.email,
      number: number ?? this.number,
      fullName: fullName ?? this.fullName,
      context: context ?? this.context,
      storeType: storeType ?? this.storeType,
      otp: otp ?? this.otp,
      countryCode: countryCode ?? this.countryCode,
      stylistLocation: stylistLocation ?? this.stylistLocation,
      stylistFullAddress: stylistFullAddress ?? this.stylistFullAddress,
      stylistType: stylistType ?? this.stylistType,
    );
  }

  @override
  List<Object> get props => [role ?? '', password ?? '', email ?? ''];
}
