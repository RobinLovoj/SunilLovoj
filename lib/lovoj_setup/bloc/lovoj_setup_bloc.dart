import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_Setup_state.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_event.dart';
import 'package:lovoj/lovoj_setup/repo/lovoj_setup_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class LovojSetupBloc extends Bloc<LovojSetupEvent, LovojSetupState> {
  final LovojSetupRepo lovjRepo;

  LovojSetupBloc({required this.lovjRepo}) : super(LovojSetupState()) {
    on<LovojSetupApplyEvent>(_apply);
  }

  FutureOr<void> _apply(LovojSetupApplyEvent event, Emitter<LovojSetupState> emit) async {
    emit(LovojSetupLoadingState());
    final result = await lovjRepo.apply(event.storeId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(LovojSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message ?? 'NA',
          isDefault: false,
          snackBarDuration: Duration(seconds: 2),
          margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 32.h),
        ).showSnackMessage();

        emit(LovojSetupAppliedState(result: data));
      },
    );
  }
}
