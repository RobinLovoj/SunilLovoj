import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/ready_made/bloc/ready_made_event.dart';
import 'package:lovoj/ready_made/bloc/ready_made_state.dart';
import 'package:lovoj/ready_made/repo/readymade_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:go_router/go_router.dart';

class ReadyMadeBloc extends Bloc<ReadyMadeEvent, ReadyMadeState> {
  final ReadyMadeRepo readyrepo;

  ReadyMadeBloc({required this.readyrepo}) : super((ReadyMadeState())) {
    on<ReadyMadeAddEvent>(_add);
    on<ReadyMadeGallaryEvent>(_gallary);
    on<ReadymadeDeleteEvent>(_delete);
  }

  FutureOr<void> _add(ReadyMadeAddEvent event, Emitter<ReadyMadeState> emit) async {
    emit(ReadyMadeLoadingState());
    final result = await readyrepo.add(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(ReadyMadeState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        event.context.pop();
        emit(ReadyMadeState());
      },
    );
  }

  FutureOr<void> _gallary(ReadyMadeGallaryEvent event, Emitter<ReadyMadeState> emit) async {
    if (event.page == 1) {
      emit(ReadyMadeLoadingState());
    } else {
      emit(ReadymadeLoadingMoreState());
    }

    final result = await readyrepo.getgallary(event.storeId, event.page, event.search);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(ReadyMadeState());
      },
      success: (data) {
        emit.isDone;
        emit(ReadyMadeGallaryState(gallary: data));
      },
    );
  }

  Future<FutureOr<void>> _delete(ReadymadeDeleteEvent event, Emitter<ReadyMadeState> emit) async {
    final result = await readyrepo.deleteReadymade(event.id);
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
