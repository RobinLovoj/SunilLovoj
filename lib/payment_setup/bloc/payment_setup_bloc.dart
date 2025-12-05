import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_event.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_state.dart';
import 'package:lovoj/payment_setup/repo/payment_setup_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class PaymentSetupBloc extends Bloc<PaymentSetupEvent, PaymentSetupState> {
  final PaymentSetupRepo paymentRepo;

  PaymentSetupBloc({required this.paymentRepo}) : super((PaymentSetupState())) {
    on<PaymentAddEvent>(_paymentSetup);
    on<PaymentSetupGetMethodsEvent>(_getPayments);
    on<UploadQrEvent>(_uploadQrImage);
  }

  FutureOr<void> _paymentSetup(PaymentAddEvent event, Emitter<PaymentSetupState> emit) async {
    emit(PaymentSetupLoadingState());
    final result = await paymentRepo.paymentSetup(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(PaymentSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(PaymentSetupState());
      },
    );
  }

  FutureOr<void> _getPayments(PaymentSetupGetMethodsEvent event, Emitter<PaymentSetupState> emit) async {
    emit(PaymentSetupMethodsLoadingState());
    final result = await paymentRepo.getPayments();
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        debugPrint(NetworkExceptions.getErrorMessage(error));
        // ReusableSnackbar(
        //   message: NetworkExceptions.getErrorMessage(error),
        //   isDefault: false,
        //   isError: true,
        // ).showSnackMessage();
        emit(PaymentSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(PaymentSetupMethodGetState(list: data));
      },
    );
  }

  FutureOr<void> _uploadQrImage(UploadQrEvent event, Emitter<PaymentSetupState> emit) async {
    emit(PaymentSetupLoadingState());
    final result = await paymentRepo.addPaymentQR(event.file!);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(PaymentSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(UploadQrImageState(file: data));
      },
    );
  }
}
