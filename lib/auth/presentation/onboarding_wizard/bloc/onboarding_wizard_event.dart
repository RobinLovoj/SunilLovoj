import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/business_profile_event.dart';
import 'package:lovoj/profile/event/personal_profile_event.dart';

class OnBoardingWizardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnBoardingProfileUpdateEvent extends OnBoardingWizardEvent {
  final String? imagePath;
  final bool forUpdate;
  final BuildContext context;
  OnBoardingProfileUpdateEvent({
    required this.imagePath,
    required this.forUpdate,
    required this.context,
  });
}

class OnBoardindWizardPersonalUpdateEvent extends OnBoardingWizardEvent {
  final PersonalProfileEvent profileEvent;
  final StoreProfileUpdateEvent storeEvent;
  OnBoardindWizardPersonalUpdateEvent({
    required this.profileEvent,
    required this.storeEvent,
  });
}
class OnBoardindWizardBusinessUpdateEvent extends OnBoardingWizardEvent {
  final BusinessProfileEvent profileEvent;
  OnBoardindWizardBusinessUpdateEvent({
    required this.profileEvent,
  });
}
