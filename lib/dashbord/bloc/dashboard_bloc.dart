import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/dashbord/bloc/dashboard_event.dart';
import 'package:lovoj/dashbord/bloc/dashboard_state.dart';
import 'package:lovoj/dashbord/repo/dashboard_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepo repo;

  DashboardBloc({required this.repo}) : super(DashboardState()) {
    on<GetDashboardDataEvent>(_getDashboardData);
  }

  Future<FutureOr<void>> _getDashboardData(GetDashboardDataEvent event, Emitter<DashboardState> emit) async {
    emit(DashboardLoadingState());
    final result = await repo.getDashboardData(event.storeId);
    result.whenOrNull(
      success: (data) {
        emit.isDone;
        emit(
          DashBoardGetDataState(
            totalCusotmers: data.totalCusotmers,
            totalOrders: data.totalOrders,
            myOrders: data.myOrders,
          ),
        );
      },
      failure: (error) {
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit.isDone;
        emit(DashboardState());
      },
      noInterNet: () {
        ReusableSnackbar(message: 'NO INTERNET', isDefault: false, isError: true).showSnackMessage();
        emit.isDone;
        emit(DashboardState());
      },
    );
  }
}
