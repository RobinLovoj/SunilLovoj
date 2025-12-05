import 'package:equatable/equatable.dart';
import 'package:lovoj/lovoj_setup/model/lovoj_setup_reponse.dart';

class LovojSetupState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LovojSetupLoadingState extends LovojSetupState {}

class LovojSetupAppliedState extends LovojSetupState {
  final LovojSetupReponse result;

  LovojSetupAppliedState({required this.result});

  LovojSetupAppliedState copyWith({
    LovojSetupReponse? result,
  }) {
    return LovojSetupAppliedState(
      result: result ?? this.result,
    );
  }
}
