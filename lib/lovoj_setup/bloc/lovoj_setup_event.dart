// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class LovojSetupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LovojSetupApplyEvent extends LovojSetupEvent {
  final String storeId;

  LovojSetupApplyEvent({required this.storeId});

  LovojSetupApplyEvent copyWith({
    String? storeId,
  }) {
    return LovojSetupApplyEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}
