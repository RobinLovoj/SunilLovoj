// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';

class PersonalProfileEvent extends ProfileEvent implements EquatableMixin {
  final PersonalProfileDatum request;
  final bool isForUpdate;
  final BuildContext context;

  const PersonalProfileEvent({
    // this.pinCode,
    required this.request,
    required this.isForUpdate,
    required this.context,
  });

  PersonalProfileEvent copyWith({
    PersonalProfileDatum? request,
    bool? isForUpdate,
    BuildContext? context,
  }) {
    return PersonalProfileEvent(
      request: request ?? this.request,
      isForUpdate: isForUpdate ?? this.isForUpdate,
      context: context ?? this.context,
    );
  }
}

@override
List<Object> get props {
  return [];
}
