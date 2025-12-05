import 'package:flutter/material.dart';
import 'package:lovoj/worker/event/worker_event.dart';

class ListedWorkerEvent extends WorkerEvent {
  ListedWorkerEvent();
  @override
  List<Object?> get props => [];
}

class ListedWorkerDeleteEvent extends WorkerEvent {
  final String token;
  final String id;
  final VoidCallback? onDeleted;
  ListedWorkerDeleteEvent({
    required this.token,
    required this.id,
    required this.onDeleted
  });
  @override
  List<Object?> get props => [];
}
