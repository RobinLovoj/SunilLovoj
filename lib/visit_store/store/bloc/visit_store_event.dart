// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'visit_store_bloc.dart';

class VisitStoreEvent extends Equatable {
  const VisitStoreEvent();


  @override
  List<Object> get props => [];
}

class VisitStoreGetStoreEvent extends VisitStoreEvent {
   final String? storeId;

  VisitStoreGetStoreEvent({required this.storeId});

  VisitStoreGetStoreEvent copyWith({
    String? storeId,
  }) {
    return VisitStoreGetStoreEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}
