// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/event/business_profile_event.dart';
import 'package:lovoj/profile/event/chaneg_password_event.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/event/factory_email_event.dart';
import 'package:lovoj/profile/event/factory_information_profile.dart';
import 'package:lovoj/profile/event/personal_profile_event.dart';
import 'package:lovoj/profile/model/change_password_model.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/model/store_details_model.dart';
import 'package:lovoj/profile/repo/profile_repo.dart';
import 'package:lovoj/profile/state/business_profile_state.dart';
import 'package:lovoj/profile/state/change_password_state.dart';
import 'package:lovoj/profile/state/complete_profile_state.dart';
import 'package:lovoj/profile/state/edit_profile_state.dart';
import 'package:lovoj/profile/state/factory_profile_state.dart';
import 'package:lovoj/profile/state/personal_profile_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

part '../event/profile_event.dart';
part '../state/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileModel? completeDataMode = ProfileModel();

  ProfileRepo profileRepo;
  ProfileBloc({
    this.completeDataMode,
    required this.profileRepo,
  }) : super(ProfileState()) {
    on<PersonalProfileEvent>(_personalProfile);
    on<BusinessProfileEvent>(_businessProfile);
    on<FactoryInformationEvent>(_factoryInformation);
    on<EditProfileEvent>(_editProfileEvent);
    on<ChangePasswordProfileEvent>(_changePasswordEvent);
    on<FactoryInformationEmailEvent>(_factoryEmailEvent);
    on<CompleteProfileEvent>(_profileEvent);
    on<StoreProfileUpdateEvent>(_storeProfile);
    on<StoreDetailsEvent>(_storeDetailsGet);
    on<SignatureProfileEvent>(_updateSignature);
  }

  FutureOr<void> _personalProfile(PersonalProfileEvent event, Emitter<ProfileState> emit) async {
    log('Persaonl event');
    emit(ProfileState(apiStatusEnum: ApiStatusEnum.loading));
    final personslProfile = await profileRepo.personalProfile(personalProfile: event);

    personslProfile?.whenOrNull(
      failure: (error) {
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.error));
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(PersonalProfileState(apiStatusEnum: ApiStatusEnum.error));
        event.context.read<GlobalDataCubit>().loginModel!.user!.personalProfileStatus = true;
      },
      success: (data) {
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.success));
        GoRouter.maybeOf(event.context)?.pop();
        emit(PersonalProfileState(apiStatusEnum: ApiStatusEnum.success, personalProfileModel: data));
      },
    );
  }

  FutureOr<void> _businessProfile(BusinessProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileState(apiStatusEnum: ApiStatusEnum.loading));
    final personslProfile = await profileRepo.businessProfile(businessProfile: event);

    personslProfile?.whenOrNull(
      failure: (error) {
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.error));
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(BusinessProfileState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.success));
        GoRouter.maybeOf(event.context)?.pop();
        emit(BusinessProfileState(apiStatusEnum: ApiStatusEnum.success, businessProfileModel: data));
      },
    );
  }

  FutureOr<void> _factoryInformation(FactoryInformationEvent event, Emitter<ProfileState> emit) async {
    emit(FactoryLoading().copyWith(apiStatusEnum: ApiStatusEnum.loading));
    final factoryInformationData = await profileRepo.factoryInformation(
        factoryInformationEvent: event.copyWith(context: event.context, token: event.token, unit8: event.unit8));
    factoryInformationData?.whenOrNull(
      failure: (error) {
        emit(FactoryProfileState(apiStatusEnum: ApiStatusEnum.error));
        BlocProvider.of<ProfileBloc>(event.context).add(CompleteProfileEvent(context: event.context));
      },
      success: (data) {
        emit(FactoryProfileState(apiStatusEnum: ApiStatusEnum.success, factoryProfileModel: data));
        BlocProvider.of<ProfileBloc>(event.context).add(CompleteProfileEvent(context: event.context));
      },
    );
  }

  FutureOr<void> _editProfileEvent(EditProfileEvent event, Emitter<ProfileState> emit) async {
    emit(CompleteProfileState(apiStatusEnum: ApiStatusEnum.success, personalProfileCompleteDataMode: completeDataMode));
    emit(EditProfileLoadingState(apiStatusEnum: ApiStatusEnum.loading));
    final editProfile = await profileRepo.editProfile(
        editProfileEvent: event.copyWith(context: event.context, imagePath: event.imagePath, token: event.token));

    editProfile?.whenOrNull(failure: (error) {
      emit(EditProfileDataState(apiStatusEnum: ApiStatusEnum.error));
      emit(CompleteProfileState(
          apiStatusEnum: ApiStatusEnum.success, personalProfileCompleteDataMode: completeDataMode));
    }, success: (data) {
      emit(
        EditProfileDataState(apiStatusEnum: ApiStatusEnum.success),
      );

      emit(
        EditProfileDataState(apiStatusEnum: ApiStatusEnum.success),
      );
      emit(CompleteProfileState(
          apiStatusEnum: ApiStatusEnum.success, personalProfileCompleteDataMode: completeDataMode));
    });
  }

  FutureOr<void> _changePasswordEvent(ChangePasswordProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileState(apiStatusEnum: ApiStatusEnum.loading));
    final changePassword = await profileRepo.changePassword(
        changePasswordProfileEvent: event.copyWith(
      currentPassword: event.currentPassword,
      newPassword: event.newPassword,
    ));
    changePassword?.whenOrNull(
      failure: (error) => emit(ChangePasswordDataState(
          apiStatusEnum: ApiStatusEnum.error,
          changePasswordModel: ChangePasswordModel(
            message: NetworkExceptions.getErrorMessage(error),
            success: false,
          ))),
      success: (data) => emit(ChangePasswordDataState(apiStatusEnum: ApiStatusEnum.success, changePasswordModel: data)),
    );
  }

  FutureOr<void> _factoryEmailEvent(FactoryInformationEmailEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(apiStatusEnum: ApiStatusEnum.loading));

    final factoryEmai = await profileRepo.factoryEmail(
        factoryInformationEmailEvent: event.copyWith(
      context: event.context,
      token: event.token,
      email: event.email,
    ));
    factoryEmai?.whenOrNull(
        failure: (error) => emit(EditProfileDataState(apiStatusEnum: ApiStatusEnum.error)),
        success: (data) => emit(
              EditProfileDataState(apiStatusEnum: ApiStatusEnum.success),
            ));
  }

  FutureOr<void> _profileEvent(CompleteProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileState(
      apiStatusEnum: ApiStatusEnum.loading,
    ));
    final profile = await profileRepo.profileCompleteData(event);
    profile?.whenOrNull(
      failure: (error) {
        emit(CompleteProfileState(
          apiStatusEnum: ApiStatusEnum.error,
        ));
      },
      success: (data) {
        completeDataMode = data;
        emit(CompleteProfileState(
            apiStatusEnum: ApiStatusEnum.success, personalProfileCompleteDataMode: completeDataMode));
      },
    );
  }

  FutureOr<void> _storeProfile(StoreProfileUpdateEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileState(apiStatusEnum: ApiStatusEnum.loading));
    final result = await profileRepo.storeProfile(event: event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        BlocProvider.of<ProfileBloc>(event.context!).add(CompleteProfileEvent(context: event.context));
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        emit.isDone;
        // ReusableSnackbar(message: data!.message!, isDefault: false).showSnackMessage();
        BlocProvider.of<ProfileBloc>(event.context!).add(CompleteProfileEvent(context: event.context));
        emit(ProfileState(apiStatusEnum: ApiStatusEnum.success));
      },
    );
  }

  FutureOr<void> personalPhoto(String file, bool isPhoto, Function(String file) callBack) async {
    final result = await profileRepo.adminPersonalPhotos(file, isPhoto);
    result?.whenOrNull(
      failure: (error) {
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        if (data != null) {
          if (isPhoto) {
            callBack(data.adminProfileImages![0].adminPersonalPhotos![0][0]);
          } else {
            callBack(data.adminProfileImages![0].adminBusinessPhotos![0][0]);
          }
        }
      },
    );
  }

  FutureOr<void> _storeDetailsGet(StoreDetailsEvent event, Emitter<ProfileState> emit) async {
    final result = await profileRepo.getStoreDetails(event.context);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(ProfileState());
      },
      success: (data) {
        emit.isDone;
        emit(StoreDetailsGetState(storeData: data!));
      },
    );
  }

  FutureOr<void> _updateSignature(SignatureProfileEvent event, Emitter<ProfileState> emit) async {
    final result = await profileRepo.uploadSignature(event.context, event.signature, isUpdate: event.isUpdate);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(ProfileState());
      },
      success: (data) {
        emit.isDone;
        emit(SignatureUpdateState(signature: data));
      },
    );
  }
}
