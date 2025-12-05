import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';
import 'package:lovoj/visit_store/store/repo/visit_repo_repo.dart';

part 'visit_store_event.dart';
part 'visit_store_state.dart';

class VisitStoreBloc extends Bloc<VisitStoreEvent, VisitStoreState> {
  final VisitStoreRepo homeRepo;
  VisitStoreBloc({required this.homeRepo}) : super(VisitStoreState()) {
    on<VisitStoreGetStoreEvent>(_storeRepo);
  }

  FutureOr<void> _storeRepo(VisitStoreGetStoreEvent event, Emitter<VisitStoreState> emit) async {
    emit(VisitStoreLoadingState());

    final storeData = await homeRepo.storeData(storeId: event.storeId ?? '');

    storeData?.whenOrNull(noInterNet: () {
      emit.isDone;
      emit(VisitStoreNoInternetState());
    }, failure: (error) {
      emit.isDone;
    }, success: (data) {
      emit.isDone;
      emit(VisitStoreListModelState(store: data ?? StoreModel()));
      emit.isDone;
      emit(VisitStoreState());
    });
  }
}
