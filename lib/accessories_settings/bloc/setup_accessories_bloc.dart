import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_event.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_state.dart';
import 'package:lovoj/accessories_settings/repo/accessories_setup_repo.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class AccessoriesSetupBloc extends Bloc<AccessoriesSetupEvent, AccessoriesSetupState> {
  final AccessoriesSetupRepo acRepo;
  AccessoriesSetupBloc({
    required this.acRepo,
  }) : super((AccessoriesSetupState())) {
    on<AccessoriesSetupAddEvent>(_add);
    on<AccessoriesSetupGallaryEvent>(_gallary);
    on<AccessoriesDeleteEvent>(_delete);
  }

  FutureOr<void> _add(AccessoriesSetupAddEvent event, Emitter<AccessoriesSetupState> emit) async {
    emit(AccessoriesSetupLoadingState());
    final result = await acRepo.add(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(AccessoriesSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        event.context.pop();
        emit(AccessoriesSetupState());
      },
    );
  }

  FutureOr<void> _gallary(AccessoriesSetupGallaryEvent event, Emitter<AccessoriesSetupState> emit) async {
    emit(AccessoriesSetupLoadingState());
    final result = await acRepo.getgallary(event.storeId, event.page, event.search);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(AccessoriesSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(AccessoriesSetupgallaryState(gallary: data));
      },
    );
  }

  Future<FutureOr<void>> _delete(AccessoriesDeleteEvent event, Emitter<AccessoriesSetupState> emit) async {
    final result = await acRepo.deleteAccessories(event.id);
    result.whenOrNull(
      failure: (error) {
        event.onDelete();
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        event.onDelete();
        ReusableSnackbar(message: data, isDefault: false).showSnackMessage();
      },
    );
  }
}
