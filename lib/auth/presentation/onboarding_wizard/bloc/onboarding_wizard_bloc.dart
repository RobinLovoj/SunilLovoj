import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_event.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/repo/profile_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class OnBoardingWizardBloc extends Bloc<OnBoardingWizardEvent, OnBoardingWizardState> {
  final ProfileRepo profileRepo;
  OnBoardingWizardBloc({required this.profileRepo}) : super(OnBoardingWizardState()) {
    on<OnBoardingProfileUpdateEvent>(_editProfile);
    on<OnBoardindWizardPersonalUpdateEvent>(_editPersonal);
    on<OnBoardindWizardBusinessUpdateEvent>(_editBusiness);
  }

  FutureOr<void> _editProfile(OnBoardingProfileUpdateEvent event, Emitter<OnBoardingWizardState> emit) async {
    emit(OnBoardingWizardProfileLoadingState());

    final result = await profileRepo.editProfile(
        editProfileEvent: EditProfileEvent(
      imagePath: event.imagePath,
      forUpdate: event.forUpdate,
      context: event.context,
    ));
    final storResult = await profileRepo.storeProfile(
      event: StoreProfileUpdateEvent(
        isImage: true,
        file: event.imagePath,
        context: event.context,
        id: event.context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
      ),
    );

    result?.whenOrNull(
      success: (data) {
        emit.isDone;
        storResult?.whenOrNull(
          failure: (error) {
            emit.isDone;
            emit(OnBoardingWizardState());
          },
          success: (storedata) {
            emit.isDone;
            emit(OnBoardingProfileUpdateState(profileModel: data!));
          },
        );
      },
      failure: (error) {
        emit.isDone;
        emit(OnBoardingWizardState());
      },
    );
  }

  FutureOr<void> _editPersonal(OnBoardindWizardPersonalUpdateEvent event, Emitter<OnBoardingWizardState> emit) async {
    emit(OnBoardingWizardProfileLoadingState());
    final result = await profileRepo.personalProfile(personalProfile: event.profileEvent);
    final storResult = await profileRepo.storeProfile(event: event.storeEvent);
    result?.whenOrNull(
      success: (data) {
        emit.isDone;
        storResult?.whenOrNull(
          failure: (error) {
            emit.isDone;
            emit(OnBoardingWizardState());
          },
          success: (storedata) {
            emit.isDone;
            emit(OnBoardingWizardPersonalUpdatedState(isSuccess: true));
          },
        );
      },
      failure: (error) {
        emit.isDone;
        emit(OnBoardingWizardState());
      },
    );
  }

  FutureOr<void> _editBusiness(OnBoardindWizardBusinessUpdateEvent event, Emitter<OnBoardingWizardState> emit) async {
    emit(OnBoardingWizardProfileLoadingState());
    final result = await profileRepo.businessProfile(businessProfile: event.profileEvent);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        debugPrint("Error ${NetworkExceptions.getErrorMessage(error)}");
        emit(OnBoardingWizardState());
      },
      success: (data) {
        emit.isDone;
        emit(OnBoardingWizardPersonalUpdatedState(isSuccess: true));
      },
    );
  }
}
