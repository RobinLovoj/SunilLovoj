// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/factory_profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class FactoryProfileState extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;
  final FactoryProfileModel? factoryProfileModel;
  const FactoryProfileState({
    this.apiStatusEnum,
    this.factoryProfileModel,
  }) : super(apiStatusEnum: apiStatusEnum);

  FactoryProfileState copyWith({
    ApiStatusEnum? apiStatusEnum,
    FactoryProfileModel? factoryProfileModel,
  }) {
    return FactoryProfileState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      factoryProfileModel: factoryProfileModel ?? this.factoryProfileModel,
    );
  }
}

class FactoryLoading extends ProfileState {
  final ApiStatusEnum? apiStatusEnum;

  FactoryLoading({this.apiStatusEnum});

  FactoryLoading copyWith({
    ApiStatusEnum? apiStatusEnum,
  }) {
    return FactoryLoading(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}
