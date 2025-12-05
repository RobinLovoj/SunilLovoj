import 'package:flutter/material.dart';
import 'package:lovoj/worker/event/worker_event.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';

class WorkerEditEvent extends WorkerEvent {
  final BuildContext context;
  final Workers worker;

  WorkerEditEvent({
    required this.context,
    required this.worker,
  });
  @override
  List<Object?> get props => [];

  WorkerEditEvent copyWith({
    Workers? worker,
    BuildContext? context,
  }) {
    return WorkerEditEvent(
      context: context ?? this.context,
      worker: worker ?? this.worker,
    );
  }
}
