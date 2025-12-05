// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';

import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class EditProfileEvent extends ProfileEvent {
  final ApiStatusEnum? apiStatusEnum;
  final String? password;
  final String? email;
  final bool forUpdate;
  final String? imagePath;
  final String? role;
  final BuildContext? context;
  final String? token;
  EditProfileEvent({
    this.apiStatusEnum,
    this.password,
    this.email,
    this.role,
    this.context,
    this.token,
    this.imagePath,
    required this.forUpdate,
  });

  EditProfileEvent copyWith({
    ApiStatusEnum? apiStatusEnum,
    String? password,
    String? email,
    String? role,
    BuildContext? context,
    String? token,
    String? imagePath,
    bool? forUpdate,
  }) {
    return EditProfileEvent(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      password: password ?? this.password,
      email: email ?? this.email,
      role: role ?? this.role,
      context: context ?? this.context,
      token: token ?? this.token,
      imagePath: imagePath ?? this.imagePath,
      forUpdate: forUpdate ?? this.forUpdate,
    );
  }
}
