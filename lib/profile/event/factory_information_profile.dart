import 'package:flutter/material.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first

class FactoryInformationEvent extends ProfileEvent {
  final List<int>? unit8;
  final BuildContext context;
  final String? token;
  final String? imagePath;
  final bool? isSignature;
  final bool? isForUpdate;

  FactoryInformationEvent({
    this.unit8,
    required this.context,
    required this.token,
    this.imagePath,
    this.isSignature,
    this.isForUpdate,
  });

  FactoryInformationEvent copyWith({
    List<int>? unit8,
    BuildContext? context,
    bool? isSignature,
    String? token,
    String? imagePath,
    bool? isForUpdate,
  }) =>
      FactoryInformationEvent(
          unit8: unit8 ?? this.unit8,
          context: context ?? this.context,
          token: token ?? this.token,
          imagePath: imagePath ?? this.imagePath,
          isSignature: isSignature ?? this.isSignature,
          isForUpdate: isForUpdate ?? this.isForUpdate);

  @override
  List<Object> get props => [unit8!, context, token ?? ''];

  @override
  bool? get stringify => true;
}
