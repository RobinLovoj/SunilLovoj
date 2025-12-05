
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/csc_list/bloc/csc_event.dart';
import 'package:lovoj/app/csc_list/bloc/csc_state.dart';
import 'package:lovoj/app/csc_list/repo/csc_repo.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CscBloc extends Bloc<CscEvent, CscState> {
  CscRepo cscListRepo;
  CscBloc({
    required this.cscListRepo,
  }) : super(CscState()) {
    on<CscListEvent>(_cscList);
    on<FullAddressEvent>(_addressList);
  }

  FutureOr<void> _cscList(CscListEvent event, Emitter<CscState> emit) async {
    emit(CscLoadingState());
    final response = await cscListRepo.countryState();
    response?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(CscState());
      },
      success: (data) {
        emit.isDone;
        countryList.value = data;
        countryList.notifyListeners();
        emit(CscListState(cscModel: data));
      },
    );
  }

  FutureOr<void> _addressList(FullAddressEvent event, Emitter<CscState> emit) async {
    emit(CscLoadingState());
    print("Bloc --> ${event.latitude} ${event.longitude}");
    final response = await cscListRepo.fullAddress(event.latitude, event.longitude);
    response?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(CscState());
      },
      success: (data) {
        emit.isDone;
        emit(FullAddressState(addressModel: data));
      },
    );
  }
}
