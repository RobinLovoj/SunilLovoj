part of 'visit_store_bloc.dart';
class VisitStoreState extends Equatable {
  const VisitStoreState();
  @override
  List<Object> get props => [];
}

class VisitStoreNoInternetState extends VisitStoreState {
  const VisitStoreNoInternetState();
}

class VisitStoreLoadingState extends VisitStoreState {}

class VisitStoreListModelState extends VisitStoreState {
  final StoreModel store;

  VisitStoreListModelState({required this.store});

  VisitStoreListModelState copyWith({
    StoreModel? store,
  }) {
    return VisitStoreListModelState(
      store: store ?? this.store,
    );
  }
}
