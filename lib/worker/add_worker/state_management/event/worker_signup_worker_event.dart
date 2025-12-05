
import 'package:flutter/material.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/worker/event/worker_event.dart';

class WorkerSignUpWorkerEvent extends WorkerEvent {
  final ApiStatusEnum? apiStatusEnum;
  final String? password;
  final String? email;
  final String? name;
  final String? imagePath;
  final String? role;
  final BuildContext? context;
  final String? token;
  final String? location;
  WorkerSignUpWorkerEvent({
    this.apiStatusEnum,
    this.password,
    this.email,
    this.name,
    this.role,
    this.context,
    this.token,
    this.imagePath,
    this.location,
  });
  @override
  List<Object?> get props => [];

  WorkerSignUpWorkerEvent copyWith({
    ApiStatusEnum? apiStatusEnum,
    String? password,
    String? email,
    String? name,
    String? role,
    BuildContext? context,
    String? token,
    String? imagePath,
    String? location,
  }) {
    return WorkerSignUpWorkerEvent(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      password: password ?? this.password,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      context: context ?? this.context,
      token: token ?? this.token,
      imagePath: imagePath ?? this.imagePath,
      location: location ?? this.location,
    );
  }
}
