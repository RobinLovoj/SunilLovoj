import 'package:flutter/material.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';

class FactoryInformationEmailEvent extends ProfileEvent {
  final BuildContext context;
  final String? token;
  final String? email;
  final bool? isSignature;
  final bool? isForUpdate;

  FactoryInformationEmailEvent({
    required this.context,
    required this.token,
    this.email,
    this.isSignature,
    this.isForUpdate,
  });

  FactoryInformationEmailEvent copyWith({
    BuildContext? context,
    bool? isSignature,
    String? token,
    String? email,
    bool? isForUpdate,
  }) =>
      FactoryInformationEmailEvent(
          context: context ?? this.context,
          token: token ?? this.token,
          email: email ?? this.email,
          isSignature: isSignature ?? this.isSignature,
          isForUpdate: isForUpdate ?? this.isForUpdate);

  @override
  List<Object> get props => [context, token ?? ''];

  @override
  bool? get stringify => true;
}
