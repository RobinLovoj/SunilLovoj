import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/auth/event/auth_bloc_event.dart';

@immutable
class CheckMailEvent extends AuthBlocEvent implements EquatableMixin {
  final String? role;
  final String? password;
  final String? email;
  final String? number;
  final String? fullName;
  final BuildContext? context;
  final String? storeType;
  final String? countryCode;
  final String? stylishLocation;
  final String? stylishFulladdress;
  final String? stylishType;
  final bool isResend;
  const CheckMailEvent({
    this.role,
    this.password,
    this.email,
    this.number,
    this.fullName,
    this.context,
    this.storeType,
    this.countryCode,
    this.stylishLocation,
    this.stylishFulladdress,
    this.stylishType,
    this.isResend = false,
  });

  CheckMailEvent copyWith({
    String? role,
    String? password,
    String? email,
    String? number,
    String? fullName,
    BuildContext? context,
    String? storeType,
    String? countryCode,
    String? stylishLocation,
    String? stylishFulladdress,
    String? stylishType,
    bool? isResend,
  }) {
    return CheckMailEvent(
        role: role ?? this.role,
        password: password ?? this.password,
        email: email ?? this.email,
        number: number ?? this.number,
        fullName: fullName ?? this.fullName,
        context: context ?? this.context,
        storeType: storeType ?? this.storeType,
        countryCode: countryCode ?? this.countryCode,
        stylishLocation: stylishLocation ?? this.stylishLocation,
        stylishFulladdress: stylishFulladdress ?? this.stylishFulladdress,
        stylishType: stylishType ?? this.stylishType,
        isResend: isResend ?? this.isResend);
  }

  @override
  List<Object> get props => [role ?? '', password ?? '', email ?? ''];
}
