// ignore_for_file: public_member_api_docs, sort_constructors_first
part of '../bloc/profile_bloc.dart';

class ProfileState extends Equatable {
  final ApiStatusEnum? apiStatusEnum;
  const ProfileState({
    this.apiStatusEnum,
  });

  @override
  List<Object> get props => [];

  ProfileState copyWith({
    ApiStatusEnum? apiStatusEnum,
  }) {
    return ProfileState(
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}

class StoreDetailsGetState extends ProfileState {
  final StoreDetailsResponseModel storeData;

  StoreDetailsGetState({
    required this.storeData,
  });
}

class SignatureUpdateState extends ProfileState {
  final SignatureData signature;

  SignatureUpdateState({super.apiStatusEnum, required this.signature});
}
