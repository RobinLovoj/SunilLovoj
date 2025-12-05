import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_edit_event.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_signup_worker_event.dart';
import 'package:lovoj/worker/add_worker/state_management/state/worker_edit.state.dart';
import 'package:lovoj/worker/add_worker/state_management/state/worker_sign_up_worker_state.dart';
import 'package:lovoj/worker/event/worker_event.dart';
import 'package:lovoj/worker/listed_user/model/listed_worker_model.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_state.dart';
import 'package:lovoj/worker/repo/add_user_repo.dart';
import 'package:lovoj/worker/state/worker_state.dart';

class WorkerBloc extends Bloc<WorkerEvent, WorkerState> {
  final WorkerRepo workerRepo;
  ListedWorkerModel? listedWorkerModel = ListedWorkerModel();
  WorkerBloc({required this.workerRepo}) : super(WorkerInitial()) {
    on<ListedWorkerEvent>(_listedWorker);
    on<WorkerSignUpWorkerEvent>(_workerSignUp);
    on<ListedWorkerDeleteEvent>(_workerDelete);
    on<WorkerEditEvent>(_editProfile);
  }

  FutureOr<void> _listedWorker(ListedWorkerEvent event, Emitter<WorkerState> emit) async {
    emit(WorkerState(apiStatusEnum: ApiStatusEnum.loading));

    final workerList = await workerRepo.userList();
    workerList?.whenOrNull(
      failure: (error) {
        emit(WorkerState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        listedWorkerModel = data;
        emit(WorkerState(
          apiStatusEnum: ApiStatusEnum.success,
        ));
        emit(ListedWorkerState(apiResult: ApiStatusEnum.success, listedWorkerModel: listedWorkerModel));
      },
    );
  }

  FutureOr<void> _workerSignUp(WorkerSignUpWorkerEvent event, Emitter<WorkerState> emit) async {
    emit(WorkerSignUpLoadingState(apiStatusEnum: ApiStatusEnum.loading));
    final workerSignUpData = await workerRepo.addUserSignUp(
      addUserLoginEvent: event.copyWith(
        context: event.context,
        email: event.email,
        name: event.name,
        imagePath: event.imagePath,
        password: event.password,
        role: event.role,
        location: event.location,
      ),
    );
    workerSignUpData?.whenOrNull(
      failure: (error) {
        GoRouter.maybeOf(event.context!)?.pop();
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(WorkerSignUpWorkerState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        // ReusableSnackbar(message: data!.message!, isDefault: false).showSnackMessage();
        emit(WorkerSignUpWorkerState(apiStatusEnum: ApiStatusEnum.success, workerSignUpModel: data));
      },
    );
  }

  FutureOr<void> _workerDelete(ListedWorkerDeleteEvent event, Emitter<WorkerState> emit) async {
    emit(WorkerState(apiStatusEnum: ApiStatusEnum.loading));
    final result = await workerRepo.deleteUser(token: event.token, id: event.id);
    result?.whenOrNull(failure: (error) {
      emit.isDone;
      emit(WorkerState(apiStatusEnum: ApiStatusEnum.error));
      ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
          .showSnackMessage();
    }, success: (data) {
      emit.isDone;
      emit(WorkerState(apiStatusEnum: ApiStatusEnum.success));
      if (event.onDeleted != null) {
        event.onDeleted?.call();
      }
      ReusableSnackbar(message: data!.message.toString(), isDefault: false).showSnackMessage();
    });
  }

  Future<void> _editProfile(WorkerEditEvent event, Emitter<WorkerState> emit) async {
    emit(WorkerEditLoadinState());
    final result = await workerRepo.editUserUpdate(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(WorkerEditState());
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        emit.isDone;
        emit(WorkerEditState());
        event.context.read<WorkerBloc>().add(ListedWorkerEvent());
        event.context.pop();
        ReusableSnackbar(message: data!.message.toString(), isDefault: false).showSnackMessage();
      },
    );
  }
}
