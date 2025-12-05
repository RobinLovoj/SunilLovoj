import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/repo/cutter_repo.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CutterBloc extends Bloc<CutterEvent, CutterState> {
  final CutterRepo cutterRepo;
  CutterBloc({required this.cutterRepo}) : super(CutterState()) {
    on<CutterGetAllTasksEvent>(_allTask);
    on<CutterGetToggleEvent>(_toggle);
    on<FabricDashNumberEvent>(_fabricDashNumVerify);
    on<CutterStatusEvent>(_inProgressORcompleted);
    on<CutterUpdateFabricEvent>(_updateFabric);
  }

  FutureOr<void> _allTask(CutterGetAllTasksEvent event, Emitter<CutterState> emit) async {
    if (event.page == 1) {
      emit(CutterLoadingState());
    } else {
      emit(CutterLoadingMoreState());
    }

    final result = await cutterRepo.getCutterWholeDetails(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(CutterState());
      },
      success: (data) {
        emit.isDone;
        emit(CutterGetAllTaskState(allTaskData: data));
      },
    );
  }

  FutureOr<void> _toggle(CutterGetToggleEvent event, Emitter<CutterState> emit) async {
    emit(CutterTogglingState());
    final result = await cutterRepo.acceptTask(event.id, event.productId, event.toggle);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(CutterState());
      },
      success: (data) {
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(CutterToggledState(res: data));
      },
    );
  }

  FutureOr<void> _fabricDashNumVerify(FabricDashNumberEvent event, Emitter<CutterState> emit) async {
    emit(CutterFabricSearchState());

    final findFabricSearchData = await cutterRepo.dashNumber(dashNumber: event.dashNumber);

    findFabricSearchData?.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(FabricDashNumState(apiStatusEnum: ApiStatusEnum.error, findFabricSearchProductModel: null));
      },
      success: (data) {
        emit.isDone;
        emit(FabricDashNumState(apiStatusEnum: ApiStatusEnum.success, findFabricSearchProductModel: data));
      },
    );
  }

  FutureOr<void> _inProgressORcompleted(CutterStatusEvent event, Emitter<CutterState> emit) async {
    if (event.page == 1) {
      emit(CutterLoadingState());
    } else {
      emit(CutterLoadingMoreState());
    }

    final result = await cutterRepo.ordersApi(event.status, event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(CutterState());
      },
      success: (data) {
        emit.isDone;
        emit(CutterGetInProgroessOrCompledState(orders: data));
      },
    );
  }

  FutureOr<void> _updateFabric(CutterUpdateFabricEvent event, Emitter<CutterState> emit) async {
    emit(CutterLoadingState());

    final result = await cutterRepo.updateFabric(
      event.dashNumber,
      event.roll,
      event.rollLength,
    );
    result.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(
        message: NetworkExceptions.getErrorMessage(error),
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(CutterState());
    }, success: (data) {
      emit.isDone;
      event.onSuccess();
      emit(CutterState());
    });
  }
}
