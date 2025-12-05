import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/quality_control/bloc/quality_control_state.dart';
import 'package:lovoj/quality_control/bloc/quality_control_event.dart';
import 'package:lovoj/quality_control/repo/quality_control_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class QcBloc extends Bloc<QcEvent, QcState> {
  final QualityControlRepo qcRepo;

  QcBloc({required this.qcRepo}) : super(QcState()) {
    on<QcGetNotAssignedEvent>(_notAssinged);
    on<QCGetToggleEvent>(_toggle);
    on<QCInProgresdOrdersEvent>(_ordersInProgress);
    on<QCCompleteOrdersEvent>(_ordersComplete);
    on<QCPassFailEvent>(_passfail);
    on<QCAlterationGetAllTaskEvent>(_alterationAllTask);
  }

  FutureOr<void> _notAssinged(QcGetNotAssignedEvent event, Emitter<QcState> emit) async {
    if (event.page == 1) {
      emit(QcLoadingState());
    } else {
      emit(QcLoadingMoreState());
    }

    final result = await qcRepo.getNotAssingedTasks(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QcState());
      },
      success: (data) {
        emit.isDone;
        emit(QcGetNotAssingedTaskState(allTaskData: data));
      },
    );
  }

  FutureOr<void> _toggle(QCGetToggleEvent event, Emitter<QcState> emit) async {
    emit(QcToggleLoadingingState());
    final result = await qcRepo.acceptTask(event.id, event.productId, event.toggle);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QcState());
      },
      success: (data) {
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QCToggledState(res: data));
      },
    );
  }

  FutureOr<void> _ordersInProgress(QCInProgresdOrdersEvent event, Emitter<QcState> emit) async {
    if (event.page == 1) {
      emit(QcLoadingState());
    } else {
      emit(QcLoadingMoreState());
    }

    final result = await qcRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(QcInProgressOrdersState(stOrders: data));
      },
    );
  }

  FutureOr<void> _ordersComplete(QCCompleteOrdersEvent event, Emitter<QcState> emit) async {
    if (event.page == 1) {
      emit(QcLoadingState());
    } else {
      emit(QcLoadingMoreState());
    }

    final result = await qcRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(QcCompleteOrdersState(stOrders: data));
      },
    );
  }

  FutureOr<void> _passfail(QCPassFailEvent event, Emitter<QcState> emit) async {
    emit(QcToggleLoadingingState());
    final result = await qcRepo.passFail(event.req);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QcState());
      },
      noInterNet: () {
        emit.isDone;
        ReusableSnackbar(
          message: 'No internet connection',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QcState());
      },
      success: (data) {
        emit.isDone;
        event.onSucess();
        emit(QcPassFailState(res: data));
      },
    );
  }

  FutureOr<void> _alterationAllTask(QCAlterationGetAllTaskEvent event, Emitter<QcState> emit) async {
    if (event.page == 1) {
      emit(QcLoadingState());
    } else {
      emit(QcLoadingMoreState());
    }

    final result = await qcRepo.getQCAlterationWholeDetails(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QcState());
      },
      success: (data) {
        emit.isDone;
        emit(QCAlterationAllTaskState(allAlterationTaskData: data));
      },
    );
  }
}
