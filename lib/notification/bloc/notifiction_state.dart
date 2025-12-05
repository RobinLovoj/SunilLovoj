import 'package:equatable/equatable.dart';
import 'package:lovoj/notification/model/notification_model.dart';

class NotificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationLoadingState extends NotificationState {}
class NotificationLoadingMoreState extends NotificationState {}

class NotificationGetState extends NotificationState {
  final NotificationGetModel notificationGet;
  NotificationGetState({required this.notificationGet});
}
