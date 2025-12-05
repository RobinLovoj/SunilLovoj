// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';

class AccessoriesSetupState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AccessoriesSetupLoadingState extends AccessoriesSetupState {}

class AccessoriesSetupgallaryState extends AccessoriesSetupState {
  final AccessoriesSetupGallary gallary;

  AccessoriesSetupgallaryState({required this.gallary});

  AccessoriesSetupgallaryState copyWith({
    AccessoriesSetupGallary? gallary,
  }) {
    return AccessoriesSetupgallaryState(
      gallary: gallary ?? this.gallary,
    );
  }
}

class AccessoriesDeleteState extends Equatable {
  const AccessoriesDeleteState();

  @override
  List<Object> get props => [];

  AccessoriesDeleteState copyWith() {
    return AccessoriesDeleteState();
  }
}

