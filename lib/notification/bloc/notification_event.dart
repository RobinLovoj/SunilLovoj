import 'package:equatable/equatable.dart';

class NotificationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationGetEvent extends NotificationEvent {
  final int page;
  NotificationGetEvent({required this.page});
}
