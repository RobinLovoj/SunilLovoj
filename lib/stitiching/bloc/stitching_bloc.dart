import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/stitiching/bloc/stitching_event.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/repo/stitching_repo.dart';

class StitchingBloc extends Bloc<StitchingEvent, StitchingState> {
  final StitchingRepo stitchingRepo;
  StitchingBloc({required this.stitchingRepo}) : super(StitchingState()) {
    on<StitchingGetAvailableTaskEvet>(_allTask);
    on<StitchingToggleEvent>(_toggle);
    on<StitchingrInProgresdOrdersEvent>(_ordersInProgress);
    on<StitchingCompleteOrdersEvent>(_ordersComplete);
    on<StitchingAlterationGetAllTaskEvent>(_alterationAllTask);
  }

  FutureOr<void> _allTask(StitchingGetAvailableTaskEvet event, Emitter<StitchingState> emit) async {
    if (event.page == 1) {
      emit(StitchingLoadingState());
    } else {
      emit(StitchingLoadingMoreState());
    }
    final result = await stitchingRepo.available(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(StitchingState());
      },
      success: (data) {
        emit.isDone;
        emit(StitchingGetAvailableState(data: data));
      },
    );
  }

  FutureOr<void> _toggle(StitchingToggleEvent event, Emitter<StitchingState> emit) async {
    emit(StitchingToggleLoadingState());
    final result = await stitchingRepo.acceptTask(event.id, event.productId, event.toggle);

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StitchingState());
      },
      success: (data) {
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(StitchingToggleState(res: data));
      },
    );
  }

  FutureOr<void> _ordersInProgress(StitchingrInProgresdOrdersEvent event, Emitter<StitchingState> emit) async {
    if (event.page == 1) {
      emit(StitchingLoadingState());
    } else {
      emit(StitchingLoadingMoreState());
    }

    final result = await stitchingRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(StitchingInProgressOrdersState(stOrders: data));
      },
    );
  }

  FutureOr<void> _ordersComplete(StitchingCompleteOrdersEvent event, Emitter<StitchingState> emit) async {
    if (event.page == 1) {
      emit(StitchingLoadingState());
    } else {
      emit(StitchingLoadingMoreState());
    }

    final result = await stitchingRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(StitchingCompleteOrdersState(stOrders: data));
      },
    );
  }

  FutureOr<void> _alterationAllTask(StitchingAlterationGetAllTaskEvent event, Emitter<StitchingState> emit) async {
    if (event.page == 1) {
      emit(StitchingLoadingState());
    } else {
      emit(StitchingLoadingMoreState());
    }

    final result = await stitchingRepo.getStitchingAlterationWholeDetails(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StitchingState());
      },
      success: (data) {
        emit.isDone;
        emit(StitchingAlterationAllTaskState(allAlterationTaskData: data));
      },
    );
  }

}
