// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';

class BusinessProfileEvent extends ProfileEvent {
  final bool isForUpdate;
  final BuildContext context;
  final BusinessProfileDatum request;
  const BusinessProfileEvent({
    required this.isForUpdate,
    required this.context,
    required this.request,
  });

  BusinessProfileEvent copyWith({
    bool? isForUpdate,
    BuildContext? context,
    BusinessProfileDatum? request,
  }) {
    return BusinessProfileEvent(
      isForUpdate: isForUpdate ?? this.isForUpdate,
      context: context ?? this.context,
      request: request ?? this.request,
    );
  }
}

@override
List<Object> get props {
  return [];
}
