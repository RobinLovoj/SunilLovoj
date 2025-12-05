// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lovoj/ready_made/model/ready_made_gallary.dart';

class ReadyMadeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReadyMadeLoadingState extends ReadyMadeState {}

class ReadymadeLoadingMoreState extends ReadyMadeState {}

class ReadyMadeGallaryState extends ReadyMadeState {
  final ReadyMadeSetupGallary gallary;

  ReadyMadeGallaryState({
    required this.gallary,
  });

  ReadyMadeGallaryState copyWith({
    ReadyMadeSetupGallary? gallary,
  }) {
    return ReadyMadeGallaryState(
      gallary: gallary ?? this.gallary,
    );
  }
}
