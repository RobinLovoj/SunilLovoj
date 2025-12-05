// ignore_for_file: public_member_api_docs, sort_constructors_first
part of '../bloc/profile_bloc.dart';

class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class CompleteProfileEvent extends ProfileEvent {
  final BuildContext? context;

  CompleteProfileEvent({this.context});

  CompleteProfileEvent copyWith({
    BuildContext? context,
  }) {
    return CompleteProfileEvent(
      context: context ?? this.context,
    );
  }
}

class StoreProfileUpdateEvent extends ProfileEvent {
  final String? file;
  final String? shopName;
  final String id;
  final bool isImage;
  final String? name;
  final String? mobileNumber;
  final String? city;
  final String? experience;
  final String? storeType;
  final String? shopAdress;
  final BuildContext? context;

  StoreProfileUpdateEvent({
    this.file,
    this.shopName,
    required this.id,
    required this.isImage,
    this.name,
    this.mobileNumber,
    this.city,
    this.experience,
    this.storeType,
    this.shopAdress,
    this.context,
  });

  StoreProfileUpdateEvent copyWith({
    String? file,
    String? shopName,
    String? id,
    bool? isImage,
    String? name,
    String? mobileNumber,
    String? city,
    String? experience,
    String? storeType,
    String? shopAdress,
    BuildContext? context,
  }) {
    return StoreProfileUpdateEvent(
      file: file ?? this.file,
      shopName: shopName ?? this.shopName,
      id: id ?? this.id,
      isImage: isImage ?? this.isImage,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      city: city ?? this.city,
      experience: experience ?? this.experience,
      storeType: storeType ?? this.storeType,
      shopAdress: shopAdress ?? this.shopAdress,
      context: context ?? this.context,
    );
  }
}

class StoreDetailsEvent extends ProfileEvent {
  final BuildContext context;

  StoreDetailsEvent({required this.context});
}

class SignatureProfileEvent extends ProfileEvent {
  final String signature;
  final bool isUpdate;
  final BuildContext context;

  SignatureProfileEvent({required this.signature, required this.isUpdate, required this.context});

  SignatureProfileEvent copyWith({
    String? signature,
    bool? isUpdate,
    BuildContext? context,
  }) {
    return SignatureProfileEvent(
      signature: signature ?? this.signature,
      isUpdate: isUpdate ?? this.isUpdate,
      context: context ?? this.context,
    );
  }
}
