import 'package:equatable/equatable.dart';
import 'package:lovoj/profile/model/edit_profile_model.dart';

class OnBoardingWizardState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnBoardingWizardProfileLoadingState extends OnBoardingWizardState {}

class OnBoardingProfileUpdateState extends OnBoardingWizardState {
  final EditProfileModel profileModel;
  OnBoardingProfileUpdateState({
    required this.profileModel,
  });
}

class OnBoardingWizardPersonalUpdatedState extends OnBoardingWizardState {
  final bool isSuccess;
  OnBoardingWizardPersonalUpdatedState({
    required this.isSuccess,
  });
}
