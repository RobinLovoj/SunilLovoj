import 'package:flutter/material.dart';
import 'package:lovoj/auth/event/auth_bloc_event.dart';

class WorkerLoginEvent extends AuthBlocEvent {
  final String? email;
  final String? password;
  final String? role;
  final BuildContext? context;
  final String? storeNumber;
  final String? token;
  final String? fcmToken;

  const WorkerLoginEvent({
    this.email,
    this.password,
    this.role,
    this.context,
    this.storeNumber,
    this.token,
    this.fcmToken,
  });

  WorkerLoginEvent copyWith({
    String? email,
    String? password,
    String? role,
    required BuildContext context,
    required String storeNumber,
    required String token,
    String? fcmToken,
  }) {
    return WorkerLoginEvent(
        email: email ?? this.email,
        password: password ?? this.password,
        role: role ?? this.role,
        context: context,
        storeNumber: storeNumber,
        token: token,
        fcmToken: fcmToken ?? this.fcmToken);
  }

  @override
  List<Object> get props => [
        email ?? '',
        password ?? "",
        role ?? '',
        context ?? BuildContext,
        token ?? ''
      ];

  @override
  bool? get stringify => true;
}
