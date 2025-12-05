import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_event.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_state.dart';
import 'package:lovoj/master_tailor/repo/master_tailor_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class MasterTailorBloc extends Bloc<MasterTailorEvent, MasterTailorState> {
  final MasterTailorRepo masterTailorRepo;
  MasterTailorBloc({required this.masterTailorRepo}) : super(MasterTailorState()) {
    on<MasterTailorGetAllTaskEvent>(_allTask);
    on<MasterTailorToggleEvent>(_toggle);
    on<MasterTailorInProgresdOrdersEvent>(_ordersInProgress);
    on<MasterTailorCompleteOrdersEvent>(_ordersComplete);
    on<MasterAlterationGetAllTaskEvent>(_alterationAllTask);
    on<MasterTailorQrCodeScanEvent>(_qrCodeScan);
    on<MasterTailorSearchByPidEvent>(_searchByPid);
  }
  FutureOr<void> _allTask(MasterTailorGetAllTaskEvent event, Emitter<MasterTailorState> emit) async {
    if (event.page == 1) {
      emit(MasterTailorLoadingState());
    } else {
      emit(MasterLoadingMoreState());
    }

    final result = await masterTailorRepo.getMasterWholeDetails(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(MasterTailorState());
      },
      success: (data) {
        emit.isDone;
        emit(MasterTailorAllTaskState(allTaskData: data));
      },
    );
  }

  FutureOr<void> _ordersInProgress(MasterTailorInProgresdOrdersEvent event, Emitter<MasterTailorState> emit) async {
    if (event.page == 1) {
      emit(MasterTailorLoadingState());
    } else {
      emit(MasterLoadingMoreState());
    }

    final result = await masterTailorRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(MasterTailorInProgressOrdersState(mTOrders: data));
      },
    );
  }

  FutureOr<void> _ordersComplete(MasterTailorCompleteOrdersEvent event, Emitter<MasterTailorState> emit) async {
    if (event.page == 1) {
      emit(MasterTailorLoadingState());
    } else {
      emit(MasterLoadingMoreState());
    }

    final result = await masterTailorRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
      },
      success: (data) {
        emit.isDone;
        emit(MasterTailorCompleteOrdersState(mTOrders: data));
      },
    );
  }

  FutureOr<void> _toggle(MasterTailorToggleEvent event, Emitter<MasterTailorState> emit) async {
    emit(MasterTailorToggleLoadingingState());
    final result = await masterTailorRepo.acceptTask(event.id, event.productId, event.toggle);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit.isDone;
        emit(MasterTailorState());
      },
      success: (data) {
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        emit.isDone;
        emit(MasterTailorToggleState(res: data));
      },
    );
  }

  FutureOr<void> _qrCodeScan(MasterTailorQrCodeScanEvent event, Emitter<MasterTailorState> emit) async {
    emit(MasterTailorQrCodeScanLoadingState());

    final result = await masterTailorRepo.qrCodeScanApi(event.id);

    result?.whenOrNull(
      failure: (error) {
        emit(MasterTailorQrCodeScanErrorState(error: NetworkExceptions.getErrorMessage(error)));
      },
      success: (data) {
        emit(MasterTailorQrCodeScanState(productDetails: data.productqr!));
      },
    );
  }

  FutureOr<void> _alterationAllTask(MasterAlterationGetAllTaskEvent event, Emitter<MasterTailorState> emit) async {
    if (event.page == 1) {
      emit(MasterTailorLoadingState());
    } else {
      emit(MasterLoadingMoreState());
    }

    final result = await masterTailorRepo.getMasterAlterationWholeDetails(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(MasterTailorState());
      },
      success: (data) {
        emit.isDone;
        emit(MasterAlterationAllTaskState(allAlterationTaskData: data));
      },
    );
  }

  FutureOr<void> _searchByPid(
    MasterTailorSearchByPidEvent event,
    Emitter<MasterTailorState> emit,
  ) async {
    emit(MasterTailorSearchByPidLoadingState());
    final result = await masterTailorRepo.searchByPid(event.pid);

    result?.when(
      success: (data) {
        if (data.productqr != null) {
          emit(MasterTailorSearchByPidState(productDetails: data.productqr!));
        } else {
          emit(MasterTailorSearchByPidErrorState(error: data.message ?? 'No product found'));
        }
      },
      failure: (error) {
        emit(MasterTailorSearchByPidErrorState(error: NetworkExceptions.getErrorMessage(error)));
      },
      noInterNet: () {},
    );
  }
}
