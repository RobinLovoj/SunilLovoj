import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/notification/bloc/notification_event.dart';
import 'package:lovoj/notification/bloc/notifiction_state.dart';
import 'package:lovoj/notification/repo/notification_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepo notificationRepo;
  NotificationBloc({required this.notificationRepo}) : super(NotificationState()) {
    on<NotificationGetEvent>(_notification);
  }

  FutureOr<void> _notification(NotificationGetEvent event, Emitter<NotificationState> emit) async {
    if (event.page == 1) {
      emit(NotificationLoadingState());
    } else {
      emit(NotificationLoadingMoreState());
    }

    final result = await notificationRepo.getNotifications(event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        );
      },
      success: (data) {
        emit.isDone;
        emit(NotificationGetState(notificationGet: data));
      },
    );
  }
}
